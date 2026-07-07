import pandas as pd

# Load Data
df = pd.read_csv(r"D:\Projects Of Data Analysis\Ecommerce_Analysis_Project\Data\Project NTI.csv")

print("Data Loaded ✅")
print(df.head())

# Cleaning
print("\nMissing Values:")
print(df.isnull().sum())

df.drop_duplicates(inplace=True)

# Dates
df['Order Date'] = pd.to_datetime(df['Order Date'])
df['Ship Date'] = pd.to_datetime(df['Ship Date'])

# Features
latest = df['Order Date'].max()

df['Days_Last'] = (latest - df['Order Date']).dt.days

df['Status'] = df['Days_Last'].apply(
    lambda x: 'Active' if x <= 90 else 'Inactive'
)

# Repeat
repeat = df.groupby('Customer ID')['Order ID'].nunique()
print("\nRepeat Customers:", len(repeat[repeat > 1]))

# New
df['Month'] = df['Order Date'].dt.to_period('M')

first = df.groupby('Customer ID')['Month'].min()

df['First_Month'] = df['Customer ID'].map(first)

df['New'] = df['Month'] == df['First_Month']

# KPIs
top_products = df.groupby('Product Name')['Sales'].sum().sort_values(ascending=False).head(10)

print("\nTop Products:")
print(top_products)

print("\nTop Categories:")
print(df.groupby('Category')['Sales'].sum())

print("\nSales by Region:")
print(df.groupby('Region')['Sales'].sum())

# Save cleaned file
df.to_csv("cleaned_data.csv", index=False)

print("\nFile saved: cleaned_data.csv ")
