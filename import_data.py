import pandas as pd
import mysql.connector
import numpy as np

# ==========================
# MySQL Connection
# ==========================
conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="root123",   
    database="blinkit_analysis"
)

cursor = conn.cursor()

# ==========================
# Read CSV
# ==========================
df = pd.read_csv("dataset/blinkit_grocery_dataset.csv")

# Replace NaN with None
df = df.replace({np.nan: None})

# ==========================
# Insert Data
# ==========================
sql = """
INSERT INTO blinkit_data
(item_fat_content,
 item_identifier,
 item_type,
 outlet_establishment_year,
 outlet_identifier,
 outlet_location_type,
 outlet_size,
 outlet_type,
 item_visibility,
 item_weight,
 sales,
 rating)
VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s)
"""

for _, row in df.iterrows():
    cursor.execute(sql, tuple(row))

conn.commit()

print(f"{cursor.rowcount} rows inserted successfully!")

cursor.close()
conn.close()