import os
import pymysql
from pathlib import Path
from dotenv import load_dotenv

# Chargement des variables d'environnement
load_dotenv(Path(__file__).parent / ".env")


# Connexion à la base de données MySQL
def get_connection():
    return pymysql.connect(
        host=os.getenv("DB_HOST"),
        port=int(os.getenv("DB_PORT")),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD"),
        database=os.getenv("DB_NAME"),
        charset="utf8mb4",
        cursorclass=pymysql.cursors.DictCursor
    )

# Exécution d'une requête SQL et récupération des résultats
def execute_query(query, params=None):
    connection = get_connection()

    try:
        with connection.cursor() as cursor:
            cursor.execute(query, params)
            return cursor.fetchall()
    finally:
        connection.close()


# Récupération de la liste des pays
def get_countries():
    return execute_query("""
        SELECT Country
        FROM Country
        ORDER BY Country
    """)


# Récupération de la liste des régions
def get_regions():
    return execute_query("""
        SELECT Region
        FROM World
        ORDER BY Region
    """)


# Récupération du mix électrique d'un pays
def get_country_data(country):
    return execute_query("""
        SELECT *
        FROM Country
        WHERE Country = %s
    """, (country,))


# Récupération du mix électrique d'une région
def get_region_data(region):
    return execute_query("""
        SELECT *
        FROM World
        WHERE Region = %s
    """, (region,))


# Aperçu du jeu de données
def get_preview():
    return execute_query("""
        SELECT *
        FROM Country
        ORDER BY Country
        LIMIT 10
    """)