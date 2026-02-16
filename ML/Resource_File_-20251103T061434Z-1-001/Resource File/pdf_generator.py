import matplotlib.pyplot as plt
import seaborn as sns
from reportlab.lib.pagesizes import letter, A4
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Image, Table, TableStyle
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.lib.units import inch
from reportlab.lib import colors
import pandas as pd
import numpy as np
from io import BytesIO
import base64

class MLReportGenerator:
    def __init__(self, filename="ml_analysis_report.pdf"):
        self.filename = filename
        self.doc = SimpleDocTemplate(filename, pagesize=A4)
        self.styles = getSampleStyleSheet()
        self.story = []
        
    def add_title(self, title):
        title_style = ParagraphStyle(
            'CustomTitle',
            parent=self.styles['Heading1'],
            fontSize=24,
            spaceAfter=30,
            alignment=1  # Center alignment
        )
        self.story.append(Paragraph(title, title_style))
        self.story.append(Spacer(1, 12))
        
    def add_section(self, title, content):
        self.story.append(Paragraph(title, self.styles['Heading2']))
        self.story.append(Spacer(1, 12))
        self.story.append(Paragraph(content, self.styles['Normal']))
        self.story.append(Spacer(1, 12))
        
    def add_metrics_table(self, metrics_dict):
        data = [['Metric', 'Value']]
        for key, value in metrics_dict.items():
            if isinstance(value, float):
                data.append([key, f"{value:.4f}"])
            else:
                data.append([key, str(value)])
                
        table = Table(data)
        table.setStyle(TableStyle([
            ('BACKGROUND', (0, 0), (-1, 0), colors.grey),
            ('TEXTCOLOR', (0, 0), (-1, 0), colors.whitesmoke),
            ('ALIGN', (0, 0), (-1, -1), 'CENTER'),
            ('FONTNAME', (0, 0), (-1, 0), 'Helvetica-Bold'),
            ('FONTSIZE', (0, 0), (-1, 0), 14),
            ('BOTTOMPADDING', (0, 0), (-1, 0), 12),
            ('BACKGROUND', (0, 1), (-1, -1), colors.beige),
            ('GRID', (0, 0), (-1, -1), 1, colors.black)
        ]))
        
        self.story.append(table)
        self.story.append(Spacer(1, 12))
        
    def add_plot_from_matplotlib(self, fig, width=6*inch, height=4*inch):
        img_buffer = BytesIO()
        fig.savefig(img_buffer, format='png', dpi=300, bbox_inches='tight')
        img_buffer.seek(0)
        
        img = Image(img_buffer, width=width, height=height)
        self.story.append(img)
        self.story.append(Spacer(1, 12))
        plt.close(fig)
        
    def generate_report(self):
        self.doc.build(self.story)
        print(f"PDF report generated: {self.filename}")

def create_ml_analysis_report(df, model, X_test, y_test, y_pred, scaler=None):
    # Calculate metrics
    from sklearn.metrics import r2_score, mean_squared_error
    r2 = r2_score(y_test, y_pred)
    mse = mean_squared_error(y_test, y_pred)
    rmse = np.sqrt(mse)
    
    # Initialize PDF generator
    pdf_gen = MLReportGenerator("House_Price_ML_Analysis.pdf")
    
    # Add title
    pdf_gen.add_title("House Price Prediction - ML Analysis Report")
    
    # Dataset overview
    pdf_gen.add_section("Dataset Overview", 
                       f"Dataset contains {df.shape[0]} samples with {df.shape[1]} features. "
                       f"Target variable: House Price")
    
    # Model performance metrics
    metrics = {
        "R² Score": r2,
        "Mean Squared Error": mse,
        "Root Mean Squared Error": rmse,
        "Training Samples": len(X_test) * 4,  # Assuming 80-20 split
        "Test Samples": len(X_test)
    }
    
    pdf_gen.add_section("Model Performance", "Linear Regression model performance metrics:")
    pdf_gen.add_metrics_table(metrics)
    
    # Create correlation heatmap
    plt.figure(figsize=(10, 8))
    corr = df.corr()
    sns.heatmap(corr, annot=True, cmap='coolwarm', center=0, fmt='.2f')
    plt.title('Feature Correlation Matrix')
    plt.tight_layout()
    pdf_gen.add_plot_from_matplotlib(plt.gcf())
    
    # Actual vs Predicted plot
    plt.figure(figsize=(8, 6))
    plt.scatter(y_test, y_pred, alpha=0.6)
    plt.plot([y_test.min(), y_test.max()], [y_test.min(), y_test.max()], 'r--', lw=2)
    plt.xlabel('Actual Price')
    plt.ylabel('Predicted Price')
    plt.title('Actual vs Predicted House Prices')
    plt.tight_layout()
    pdf_gen.add_plot_from_matplotlib(plt.gcf())
    
    # Feature importance
    if hasattr(model, 'coef_'):
        feature_names = df.drop('price', axis=1).columns
        coefficients = model.coef_
        
        plt.figure(figsize=(10, 6))
        feature_importance = pd.DataFrame({
            'Feature': feature_names,
            'Coefficient': coefficients
        }).sort_values('Coefficient', key=abs, ascending=True)
        
        plt.barh(range(len(feature_importance)), feature_importance['Coefficient'])
        plt.yticks(range(len(feature_importance)), feature_importance['Feature'])
        plt.xlabel('Coefficient Value')
        plt.title('Feature Importance (Linear Regression Coefficients)')
        plt.tight_layout()
        pdf_gen.add_plot_from_matplotlib(plt.gcf())
    
    # Generate the PDF
    pdf_gen.generate_report()
    return "House_Price_ML_Analysis.pdf"