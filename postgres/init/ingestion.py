import psycopg2
import snowflake.connector
import os

# Connexion PostgreSQL
pg_conn = psycopg2.connect(
    host=os.getenv('POSTGRES_HOST', 'localhost'),
    port=os.getenv('POSTGRES_PORT', 5432),
    database=os.getenv('POSTGRES_DB', 'bookshop'),
    user=os.getenv('POSTGRES_USER', 'admin'),
    password=os.getenv('POSTGRES_PASSWORD', 'admin123')
)

# Connexion Snowflake
sf_conn = snowflake.connector.connect(
    account=os.getenv('SNOWFLAKE_ACCOUNT', 'cggybuo-cu95626'),
    user=os.getenv('SNOWFLAKE_USER', 'sahra02'),
    password=os.getenv('SNOWFLAKE_PASSWORD', 'T0uch3P@5byebye'),
    database=os.getenv('SNOWFLAKE_DATABASE', 'BOOKSHOP'),
    schema='RAW',
    warehouse=os.getenv('SNOWFLAKE_WAREHOUSE', 'COMPUTE_WH'),
    role=os.getenv('SNOWFLAKE_ROLE', 'ACCOUNTADMIN')
)

tables = ['category', 'books', 'customers', 'factures', 'ventes']

pg_cursor = pg_conn.cursor()
sf_cursor = sf_conn.cursor()

for table in tables:
    print(f"Ingestion de la table {table}...")
    
    # Lire depuis PostgreSQL
    pg_cursor.execute(f"SELECT * FROM {table}")
    rows = pg_cursor.fetchall()
    col_names = [desc[0] for desc in pg_cursor.description]
    
    if rows:
        # Insérer dans Snowflake
        placeholders = ', '.join(['%s'] * len(col_names))
        cols = ', '.join(col_names)
        sf_cursor.executemany(
            f"INSERT INTO BOOKSHOP.RAW.{table.upper()} ({cols}) VALUES ({placeholders})",
            rows
        )
        sf_conn.commit()
        print(f"  {len(rows)} lignes insérées dans Snowflake.RAW.{table.upper()}")

pg_cursor.close()
sf_cursor.close()
pg_conn.close()
sf_conn.close()

print("Ingestion terminée avec succès !")