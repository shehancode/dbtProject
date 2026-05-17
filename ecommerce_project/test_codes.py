import duckdb
import numpy
import pandas

# # connect (creates file if not exists)
con = duckdb.connect("ecommerce_project.duckdb")
#
# # run SQL
# con.execute("""
# CREATE OR REPLACE TABLE raw_orders AS
# SELECT *
# FROM read_csv_auto('data/online_retail.csv');
# """)
#
# print("raw_orders created successfully")

print(con.execute("DESCRIBE stg_orders").fetchdf())
