import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import StandardScaler
from sklearn.linear_model import LinearRegression
import seaborn as sns
from sklearn.preprocessing import LabelEncoder

# Load the data
print("Loading dataset...")
df = pd.read_csv('Housing.csv')
print('Dataset shape:', df.shape)
print('\nFirst 5 rows:')
print(df.head())

print('\nDataset info:')
df.info()

print('\nDuplicates:', df.duplicated().sum())
print('\nMissing values:')
print(df.isnull().sum())

print('\nCategorical columns:')
categorical_cols = df.select_dtypes(include=['object']).columns
print(categorical_cols.tolist())

# Encode categorical variables
le = LabelEncoder()
for col in categorical_cols:
    df[col] = le.fit_transform(df[col])

print('\nDataset after encoding:')
print(df.head())

# Prepare features and target
X = df.drop('price', axis=1)
y = df['price']

# Split the data
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)

# Scale the features
scaler = StandardScaler()
X_train_scaled = scaler.fit_transform(X_train)
X_test_scaled = scaler.transform(X_test)

# Train the model
model = LinearRegression()
model.fit(X_train_scaled, y_train)

# Make predictions
y_pred = model.predict(X_test_scaled)

# Calculate accuracy
from sklearn.metrics import r2_score, mean_squared_error
r2 = r2_score(y_test, y_pred)
mse = mean_squared_error(y_test, y_pred)

print(f'\nModel Performance:')
print(f'R² Score: {r2:.4f}')
print(f'Mean Squared Error: {mse:.2f}')
print(f'Root Mean Squared Error: {np.sqrt(mse):.2f}')

print('\nModel training completed successfully!')