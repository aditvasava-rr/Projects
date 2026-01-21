from django.apps import AppConfig
from django.db import connection

class HealthcheckConfig(AppConfig):
    default_auto_field = 'django.db.models.BigAutoField'
    name = 'healthcheck'

    def ready(self):
        try:
            with connection.cursor() as cursor:
                cursor.execute("SELECT 1")
            print("Connection to Database Successful")
        
        except Exception as e:
            print("Database Connection Failed")
            print(e)
