import pymysql
import csv
from pathlib import Path
from getpass import getpass

# Connexion à la base de données MySQL
connection = pymysql.connect(
    host="localhost",
    port=3306,
    user="root",
    password=getpass("Mot de passe MySQL : "),
    database="CarbonFootprint",
    charset="utf8mb4"
)

# Chemin du fichier CSV
file = Path(__file__).parent / "data" / "carbon-footprint-data.csv"

# Lecture du fichier CSV
with open(file, encoding="cp1252") as f:
    rows = list(csv.reader(f, delimiter=";"))

# Séparation des données par pays et par région
country_data = rows[1:142]
world_data = rows[143:]

# Insertion des données dans les tables
with connection.cursor() as cursor:

    cursor.executemany("""
        INSERT INTO Country
        (Country, Coal, Gas, Oil, Hydro, Renewable, Nuclear)
        VALUES (%s, %s, %s, %s, %s, %s, %s)
    """, country_data)

    cursor.executemany("""
        INSERT INTO World
        (Region, Coal, Gas, Oil, Hydro, Renewable, Nuclear)
        VALUES (%s, %s, %s, %s, %s, %s, %s)
    """, world_data)

# Validation des insertions
connection.commit()

print(f"Country : {len(country_data)} lignes importées.")
print(f"World : {len(world_data)} lignes importées.")

# Fermeture de la connexion
connection.close()