import snowflake.connector
from snowflake.connector.pandas_tools import write_pandas
import pandas as pd
import os


# 1. Establish Connection
conn = snowflake.connector.connect(
    user='USERNAME',
    password='PASSWORD',
    account='ACCCOUNT_NAME',
    warehouse='COMPUTE_WH',
    database='DATABASE_NAME',
    schema='SCHEMA_NAME'
)


# Set the path to the file you'd like to load

file_path = "" #give your path where data is stored

all_files = os.listdir(file_path)

csv_files = [f for f in all_files if f.endswith('.csv')]

for i in csv_files:
    df = pd.read_csv(file_path + "\\" + i)
    name = i.split(".")[0].upper()
    success, nchunks, nrows, _ = write_pandas(
        conn=conn,
        df=df,
        table_name=name,
        auto_create_table=True
    )

    print(f"Successfully loaded {nrows} rows.")
conn.close()