from flask import Flask, render_template, request
from database import (
    get_countries,
    get_regions,
    get_country_data,
    get_region_data,
    get_preview
)
import math

app = Flask(__name__)

# Facteurs d'émission médians en gCO2/kWh
EMISSION_FACTORS = {
    "Coal": 820,
    "Gas": 490,
    "Oil": 740,
    "Hydro": 24,
    "Renewable": 41,
    "Nuclear": 12
}

# Traduction des sources d'énergie
ENERGY_NAMES = {
    "Coal": "Charbon",
    "Gas": "Gaz naturel",
    "Oil": "Pétrole",
    "Hydro": "Hydroélectricité",
    "Renewable": "Énergies renouvelables",
    "Nuclear": "Nucléaire"
}


# Calcul de l'intensité carbone par source d'énergie
def calculate_emissions(data):
    results = []
    total_emissions = 0

    for source, factor in EMISSION_FACTORS.items():
        percentage = float(data[source])
        contribution = percentage / 100 * factor

        results.append({
            "source": ENERGY_NAMES[source],
            "percentage": percentage,
            "factor": factor,
            "contribution": round(contribution, 2)
        })

        total_emissions += contribution

    return results, total_emissions


# Page principale de l'application
@app.route("/", methods=["GET", "POST"])
def index():

    countries = get_countries()
    regions = get_regions()
    preview = get_preview()

    # Valeurs par défaut
    selection_type = request.form.get("selection_type", "country")
    selection = request.form.get("selection", "Albania")
    power = request.form.get("power", default=1.0, type=float)

    # Validation de la puissance électrique
    if not math.isfinite(power) or power < 0:
        power = 1.0

    # Récupération des données sélectionnées
    if selection_type == "country":
        data = get_country_data(selection)
    else:
        data = get_region_data(selection)

    # Initialisation des résultats
    results = []
    total_emissions = 0
    annual_emissions = 0
    trees = 0

    if data:
        results, total_emissions = calculate_emissions(data[0])

        # Conversion en kgCO2/kWh et calcul annuel
        annual_emissions = total_emissions / 1000 * 24 * 365 * power

        # Estimation du nombre d'arbres nécessaires
        trees = math.ceil(annual_emissions / 25)

    return render_template(
        "index.html",
        countries=countries,
        regions=regions,
        preview=preview,
        selection_type=selection_type,
        selection=selection,
        power=power,
        results=results,
        total_emissions=round(total_emissions, 2),
        annual_emissions=round(annual_emissions, 2),
        trees=trees
    )


if __name__ == "__main__":
    app.run(debug=True)