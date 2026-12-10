import pandas as pd
from sqlalchemy import create_engine, URL
from pathlib import Path
from getpass import getpass

# Connexion à MySQL
url = URL.create(
    drivername="mysql+pymysql",
    username="root",
    password=getpass("Mot de passe MySQL : "),
    host="localhost",
    port=3306,
    database="hello_dbms"
)

engine = create_engine(url)

# Dossier contenant les fichiers CSV
data_folder = Path(__file__).parent / "data"

# Liste des tables à importer
tables = ["world", "nobel", "game", "goal", "eteam"]

# Importation des données
for table in tables:
    file = data_folder / f"{table}.csv"

    df = pd.read_csv(file)

    df.to_sql(
        name=table,
        con=engine,
        if_exists="fail",
        index=False
    )

    print(f"{table} : {len(df)} lignes importées.")

engine.dispose()