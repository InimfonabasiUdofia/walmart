from airflow.sdk import dag,task
# from airflow.operators.bash import BashOperator
# from airflow.models import Variable
# from datetime import datetime, timedelta

           # where profiles.yml sits

@dag
def  orchestrate():

    @task
    def injest_cdc():
        return "cdc data injested"

    @task.bash
    def clean_target():
        return "rm -rf /usr/local/airflow/jaffle_shop/target && rm -rf /usr/local/airflow/jaffle_shop/logs"


    @task.bash
    def source_freshness():
        return "cd /usr/local/airflow/jaffle_shop && dbt deps && dbt source freshness"

silver_technical = BashOperator(
    task_id ="silver_technical",
    bash_command ="cd /usr/local/airflow/jaffle_shop && dbt run --select silver_t"
)

    injest_cdc() >> clean_target() >> source_freshness() >> silver_technical

orchestrate()