from airflow import DAG
from airflow.operators.bash import BashOperator
from datetime import datetime, timedelta

default_args = {
    'owner': 'airflow',
    'depends_on_past': False,
    'start_date': datetime(2024, 1, 1),
    'retries': 1,
    'retry_delay': timedelta(minutes=5),
}

with DAG(
    'bookshop_pipeline',
    default_args=default_args,
    description='Pipeline DBT Bookshop - RAW -> STAGGING -> WAREHOUSE -> MARTS',
    schedule_interval='@daily',
    catchup=False,
) as dag:

    dbt_staging = BashOperator(
        task_id='dbt_staging',
        bash_command='cd /opt/dbt && dbt run --select staging',
    )

    dbt_warehouse = BashOperator(
        task_id='dbt_warehouse',
        bash_command='cd /opt/dbt && dbt run --select warehouse',
    )

    dbt_marts = BashOperator(
        task_id='dbt_marts',
        bash_command='cd /opt/dbt && dbt run --select marts',
    )

    dbt_staging >> dbt_warehouse >> dbt_marts