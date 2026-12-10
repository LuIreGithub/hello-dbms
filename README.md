# Hello DBMS

## Présentation du projet

La donnée est au cœur de nombreux domaines, notamment de la
Data Science et de l'intelligence artificielle. Avant de pouvoir
analyser des données ou entraîner des modèles d'apprentissage
automatique, il est nécessaire de savoir comment les stocker,
les organiser, les manipuler et les exploiter.

L'objectif de ce projet est de découvrir les systèmes de gestion
de bases de données, leur fonctionnement ainsi que le langage SQL.

Le projet s'articule autour de trois axes :

- Une veille technologique sur les données et les bases de données.
- Une série d'exercices pratiques permettant d'explorer les
  différentes fonctionnalités du langage SQL.
- Le développement d'une application web permettant d'estimer
  l'empreinte carbone liée à la production d'électricité.

Une attention particulière est portée à la compréhension des
notions techniques à travers des exemples concrets, des analogies
et des schémas accessibles à un public non initié.

## Veille technologique

### A. Qu'est-ce qu'une donnée ?

Une donnée est un élément brut qui représente une observation,
une mesure, un fait ou une caractéristique.

Une donnée peut être collectée, stockée, traitée et analysée
afin d'en extraire des informations utiles.

Par exemple, la valeur 25 est une donnée brute. Si l'on précise
qu'il s'agit de la température extérieure à Marseille en degrés
Celsius, cette donnée prend un sens et devient une information.

#### Les différentes formes de données

Une donnée peut se présenter sous plusieurs formes :

- Numérique : un prix, une température, un âge.
- Textuelle : un nom, un commentaire, un article.
- Booléenne : vrai ou faux.
- Temporelle : une date, une heure.
- Visuelle : une photographie, une image satellite.
- Sonore : un enregistrement audio.
- Vidéo : une séquence d'images animées.

#### Les différents niveaux de structuration

| Type de données | Description | Exemples |
|---|---|---|
| Structurées | Organisées selon un schéma défini | Table SQL, fichier CSV |
| Semi-structurées | Organisées à l'aide de balises ou de clés, sans structure tabulaire fixe | JSON, XML |
| Non structurées | Sans schéma tabulaire prédéfini | Images, vidéos, textes libres |

#### Une analogie du quotidien

On peut comparer ces trois catégories à différentes manières
de ranger des documents :

- Les données structurées ressemblent à un classeur dans lequel
  chaque document possède une place précise.
- Les données semi-structurées ressemblent à des dossiers
  étiquetés dont le contenu peut varier.
- Les données non structurées ressemblent à une boîte contenant
  des photographies, des lettres et des enregistrements.

#### Schéma récapitulatif

```mermaid
flowchart TD
    A[Données] --> B[Structurées]
    A --> C[Semi-structurées]
    A --> D[Non structurées]

    B --> E[Tables SQL et CSV]
    C --> F[JSON et XML]
    D --> G[Images, textes et vidéos]
```

### B. Les critères de qualité des données

La qualité des données désigne leur capacité à répondre
correctement aux besoins pour lesquels elles sont utilisées.

Des données de mauvaise qualité peuvent entraîner des analyses
incorrectes, des décisions inadaptées et des modèles
d'intelligence artificielle peu fiables.

#### Les principaux critères de qualité

| Critère | Définition | Exemple |
|---|---|---|
| Exactitude (Accuracy) | La donnée correspond à la réalité. | L'âge enregistré d'une personne correspond à son âge réel. |
| Complétude (Completeness) | Les informations nécessaires sont présentes. | Un formulaire ne contient pas de champs obligatoires manquants. |
| Cohérence (Consistency) | Les données ne se contredisent pas. | Une personne possède la même date de naissance dans deux bases de données. |
| Validité (Validity) | La donnée respecte les formats et les règles définis. | Un pourcentage est compris entre 0 et 100. |
| Unicité (Uniqueness) | Une même entité n'est pas enregistrée plusieurs fois inutilement. | Un client ne possède pas plusieurs fiches identiques. |
| Actualité (Timeliness) | Les données sont suffisamment récentes pour l'usage prévu. | L'adresse d'un client est mise à jour après son déménagement. |

#### Une analogie du quotidien

Imaginons le carnet d'adresses d'une personne.

Pour être de bonne qualité, ce carnet doit contenir des
numéros de téléphone corrects, des coordonnées complètes,
des informations cohérentes, des numéros au format valide,
des contacts sans doublons et des adresses à jour.

Si ces critères ne sont pas respectés, il devient difficile
de contacter les personnes enregistrées.

Il en va de même pour une base de données : sa qualité
conditionne la fiabilité de son utilisation.

#### Comment mesurer la qualité des données ?

Certains critères peuvent être évalués à l'aide d'indicateurs
quantitatifs :

- Taux de complétude : proportion de valeurs attendues
  effectivement renseignées.
- Taux de validité : proportion de valeurs respectant
  les règles définies.
- Taux d'exactitude : proportion de valeurs vérifiées
  correspondant à la réalité.

Par exemple, si une colonne contient 100 valeurs attendues
dont 15 sont manquantes, son taux de complétude est de 85 %.

#### Schéma récapitulatif

```mermaid
flowchart TD
    A[Qualité des données] --> B[Exactitude]
    A --> C[Complétude]
    A --> D[Cohérence]
    A --> E[Validité]
    A --> F[Unicité]
    A --> G[Actualité]

    B --> H[Données fiables]
    C --> H
    D --> H
    E --> H
    F --> H
    G --> H

    H --> I[Analyses et décisions plus fiables]
```

#### Application dans notre projet

Lors de l'analyse de la table world, on a notamment identifié
des valeurs numériques stockées sous forme de texte avec
des virgules comme séparateurs décimaux.

La création de la vue world_clean a permis de convertir
ces valeurs en données numériques exploitables par SQL.

Cette étape de préparation améliore la validité des données
pour les calculs et facilite leur analyse, sans modifier
la table d'origine.

### C. Data Lake, Data Warehouse et Lakehouse

Avec l'augmentation du volume et de la diversité des données,
différentes architectures de stockage ont été développées
pour répondre aux besoins des entreprises.

#### Data Lake (lac de données)

Un Data Lake est un espace de stockage permettant de conserver
de grandes quantités de données dans leur format d'origine,
qu'elles soient structurées, semi-structurées ou non structurées.

Les données peuvent être transformées au moment de leur
utilisation, selon les besoins de l'analyse.

Il est particulièrement adapté à l'exploration des données,
au Big Data et aux projets de Machine Learning.

**Exemple :** une entreprise souhaite conserver les données
de ses capteurs, les transactions de ses clients, des images
et des fichiers audio pour de futures analyses.

```mermaid
flowchart TD
    A[Fichiers CSV] --> E[(Data Lake)]
    B[Images et vidéos] --> E
    C[Fichiers JSON] --> E
    D[Données de capteurs] --> E

    E --> F[Préparation des données]
    F --> G[Analyse]
    F --> H[Machine Learning]
```

#### Data Warehouse (entrepôt de données)

Un Data Warehouse est un système de stockage centralisé
conçu principalement pour l'analyse de données.

Les données sont généralement nettoyées, transformées et
organisées selon une structure définie avant leur intégration
dans les tables utilisées pour l'analyse.

Cette architecture facilite les requêtes analytiques,
la création de rapports et la prise de décision.

**Exemple :** une chaîne de supermarchés centralise les données
de ses ventes afin de comparer le chiffre d'affaires de ses
différents magasins.

```mermaid
flowchart TD
    A[Ventes] --> D[Nettoyage et transformation]
    B[Clients] --> D
    C[Produits] --> D

    D --> E[(Data Warehouse)]
    E --> F[Tableaux de bord]
    E --> G[Rapports statistiques]
    E --> H[Aide à la décision]
```

#### Data Lakehouse

Un Data Lakehouse est une architecture hybride qui combine
la flexibilité du Data Lake avec les capacités de gestion
et d'analyse du Data Warehouse.

Il permet de stocker différents types de données tout en
proposant des mécanismes de contrôle, de structuration,
de gestion des transactions et d'optimisation des requêtes.

Il permet ainsi de réaliser des analyses SQL et des projets
de Machine Learning à partir d'une même architecture.

**Exemple :** une plateforme de commerce en ligne souhaite
analyser ses ventes, créer des tableaux de bord et entraîner
des modèles de recommandation de produits.

```mermaid
flowchart TD
    A[Données structurées] --> D[(Data Lakehouse)]
    B[Données semi-structurées] --> D
    C[Données non structurées] --> D

    D --> E[Gestion et organisation des données]

    E --> F[Analyses SQL]
    E --> G[Tableaux de bord]
    E --> H[Machine Learning]
```

#### Comparaison des trois architectures

| Critère | Data Lake | Data Warehouse | Data Lakehouse |
|---|---|---|---|
| Types de données | Tous types | Principalement structurées | Tous types |
| Organisation | Flexible | Schéma défini | Flexible et contrôlée |
| Transformation | Souvent au moment de l'utilisation | Généralement avant l'intégration analytique | Les deux approches |
| Utilisation principale | Exploration et Machine Learning | Analyse et reporting | Analyse et intelligence artificielle |
| Exemples de technologies | Amazon S3, Azure Data Lake Storage | Snowflake, Amazon Redshift | Delta Lake, Apache Iceberg |

#### Une analogie du quotidien

Imaginons trois manières d'organiser une bibliothèque.

- Le Data Lake ressemble à une grande réserve dans laquelle
  on conserve des livres, des journaux, des photographies
  et des enregistrements dans leur format d'origine.

- Le Data Warehouse ressemble à une bibliothèque organisée,
  dans laquelle les documents sont classés par catégorie,
  auteur et date afin de faciliter leur recherche.

- Le Data Lakehouse combine les deux approches : il permet
  de conserver des documents de différents formats tout en
  disposant d'un système de classement et de recherche efficace.

Le choix d'une architecture dépend donc de la nature des
données, du volume à traiter et des objectifs de l'organisation.

### D. Les systèmes de gestion de bases de données (SGBD)

Un système de gestion de bases de données (SGBD), ou Database
Management System (DBMS) en anglais, est un logiciel permettant
de créer, d'organiser, de consulter, de modifier et de gérer
des bases de données.

Il joue le rôle d'intermédiaire entre les utilisateurs,
les applications et les données stockées.

Il est important de distinguer la base de données, qui contient
les informations, du SGBD, qui permet de les gérer.

#### Les principales fonctionnalités d'un SGBD

- Création et organisation des bases de données.
- Insertion, modification et suppression des données.
- Recherche et consultation des informations.
- Gestion des droits d'accès et de la sécurité.
- Contrôle de l'intégrité des données.
- Gestion des accès simultanés.
- Sauvegarde et récupération des données.

#### Exemples de SGBD

| SGBD | Type | Exemple d'utilisation |
|---|---|---|
| MySQL | Relationnel | Applications web et sites de commerce en ligne |
| PostgreSQL | Relationnel | Applications complexes et données géographiques |
| SQLite | Relationnel embarqué | Applications mobiles et locales |
| DuckDB | Relationnel analytique embarqué | Analyse de données et traitement de fichiers CSV |
| MongoDB | Non relationnel, orienté documents | Catalogues de produits et contenus web |
| Redis | Non relationnel, clé-valeur | Gestion du cache et des sessions utilisateurs |

#### Fonctionnement d'un SGBD

```mermaid
flowchart TD
    A[Utilisateur] --> C[SGBD]
    B[Application] --> C

    C --> D[Gestion des requêtes]
    C --> E[Sécurité et intégrité]

    D <--> F[(Base de données)]
    E <--> F
```

#### Une analogie du quotidien

On peut comparer une base de données à une bibliothèque
et le SGBD à son bibliothécaire.

La bibliothèque contient les livres, tandis que le
bibliothécaire est chargé de les organiser, de les retrouver,
d'enregistrer les nouveaux ouvrages et de contrôler les
emprunts.

Lorsqu'un lecteur recherche un livre, il peut demander
au bibliothécaire de le retrouver plutôt que de parcourir
l'ensemble des rayons.

De la même manière, un utilisateur transmet une requête
au SGBD, qui recherche les données correspondantes et
renvoie le résultat.

#### Application dans notre projet

Dans un premier temps, on a utilisé DuckDB pour importer
les fichiers CSV et réaliser les premières requêtes SQL.

DuckDB présente l'avantage de fonctionner directement
dans l'environnement local, sans nécessiter l'installation
d'un serveur de bases de données.

Cependant, certaines opérations liées à la modification
des contraintes de clés étrangères n'étaient pas prises
en charge par DuckDB.

On a donc choisi de migrer vers MySQL afin de poursuivre
les exercices de modélisation relationnelle et de gestion
des contraintes d'intégrité.

MySQL a également été utilisé pour stocker les données
de l'application de calcul d'empreinte carbone.

```mermaid
flowchart LR
    A[Fichiers CSV] --> B[DuckDB]
    B -->|Migration| C[(MySQL)]
    D[Application Flask] <-->|Requêtes SQL| C
    E[Utilisateur] <--> D
```

### E. Les bases de données relationnelles et non relationnelles

#### Les bases de données relationnelles

Une base de données relationnelle organise les données
sous forme de tables composées de lignes et de colonnes.

Chaque ligne représente un enregistrement et chaque colonne
représente une caractéristique de cet enregistrement.

Les tables peuvent être reliées entre elles grâce à des
clés primaires et des clés étrangères.

Cette organisation permet de limiter la redondance des
données et de garantir leur intégrité.

Le langage SQL permet notamment d'interroger et de manipuler
les données de ces bases.

**Exemples de SGBD relationnels :** MySQL, PostgreSQL,
SQLite et Oracle Database.

#### Exemple d'une base de données relationnelle

Considérons une entreprise qui souhaite gérer ses employés
et ses départements.

Table Employees :

| employee_id | first_name | last_name | department_id |
|---|---|---|---|
| 1 | Alice | Martin | 10 |
| 2 | Paul | Bernard | 20 |
| 3 | Emma | Robert | 10 |

Table Departments :

| department_id | department_name |
|---|---|
| 10 | IT |
| 20 | Marketing |

Grâce à la colonne department_id, on peut identifier
le département auquel appartient chaque employé sans
répéter toutes les informations du département.

```mermaid
erDiagram
    DEPARTMENTS ||--o{ EMPLOYEES : contient

    DEPARTMENTS {
        int department_id PK
        string department_name
    }

    EMPLOYEES {
        int employee_id PK
        string first_name
        string last_name
        int department_id FK
    }
```

#### Les bases de données non relationnelles

Une base de données non relationnelle, souvent appelée
NoSQL, utilise des modèles de stockage différents
du modèle relationnel traditionnel.

Elle ne repose pas nécessairement sur des tables
composées de lignes et de colonnes.

Elle peut offrir une structure plus flexible, adaptée
à des données hétérogènes ou évolutives.

Il existe plusieurs catégories de bases de données NoSQL :

| Type | Organisation des données | Exemple de SGBD |
|---|---|---|
| Documents | Documents similaires à des objets JSON | MongoDB |
| Clé-valeur | Association entre une clé et une valeur | Redis |
| Colonnes larges | Familles de colonnes | Cassandra |
| Graphes | Nœuds et relations | Neo4j |

#### Exemple d'une base orientée documents

Imaginons un site de commerce en ligne proposant
des produits ayant des caractéristiques différentes.

Un ordinateur et un vêtement ne possèdent pas
nécessairement les mêmes attributs.

```json
[
    {
        "id": 1,
        "produit": "Ordinateur",
        "prix": 850,
        "RAM": "16 Go",
        "stockage": "512 Go"
    },
    {
        "id": 2,
        "produit": "T-shirt",
        "prix": 25,
        "taille": "M",
        "couleur": "Noir"
    }
]
```

Dans une base orientée documents, ces deux produits
peuvent appartenir à une même collection tout en
possédant des caractéristiques différentes.

#### Comparaison des deux modèles

| Critère | Relationnel | Non relationnel |
|---|---|---|
| Organisation | Tables | Documents, graphes, clé-valeur, etc. |
| Schéma | Généralement prédéfini | Variable selon le modèle |
| Relations | Clés et jointures | Dépendent du modèle utilisé |
| Interrogation | Principalement SQL | Dépend du SGBD |
| Exemples d'applications | Gestion bancaire, comptabilité, gestion du personnel | Réseaux sociaux, catalogues de produits, cache |

#### Une analogie du quotidien

Une base relationnelle ressemble à un ensemble de
classeurs administratifs contenant des formulaires
standardisés et reliés par des numéros de référence.

Une base non relationnelle orientée documents ressemble
davantage à un ensemble de dossiers individuels dont
le contenu peut varier selon les besoins.

Aucun des deux modèles n'est systématiquement meilleur
que l'autre. Le choix dépend de la nature des données,
des relations entre elles et des besoins de l'application.

#### Application dans notre projet

Dans le Job 8, on a utilisé le modèle relationnel
pour représenter l'organisation d'une entreprise
à travers les tables Employees, Departments et Projects.

Les relations entre ces tables permettent de retrouver
les employés d'un département, d'identifier son responsable
et d'analyser les projets qui lui sont associés.

### F. Les clés primaires et les clés étrangères

Dans une base de données relationnelle, les clés permettent
d'identifier les enregistrements et d'établir des relations
entre les différentes tables.

#### La clé primaire (Primary Key)

Une clé primaire est une colonne ou un ensemble de colonnes
permettant d'identifier de manière unique chaque enregistrement
d'une table.

Elle possède deux propriétés fondamentales :

- Elle doit être unique.
- Elle ne peut pas contenir de valeur NULL.

Une table ne peut posséder qu'une seule clé primaire,
mais celle-ci peut être composée de plusieurs colonnes.
On parle alors de clé primaire composite.

**Exemple :**

| student_id (PK) | first_name | last_name |
|---|---|---|
| 101 | Alice | Martin |
| 102 | Paul | Bernard |
| 103 | Alice | Martin |

Même si deux étudiants possèdent le même nom et le même
prénom, leur identifiant permet de les distinguer.

#### La clé étrangère (Foreign Key)

Une clé étrangère est une colonne ou un ensemble de colonnes
qui fait référence à une clé primaire ou à une autre clé
unique d'une table.

Elle permet d'établir une relation entre les tables
et de garantir l'intégrité référentielle.

Contrairement à une clé primaire, une clé étrangère :

- Peut contenir des valeurs répétées.
- Peut contenir une valeur NULL si les contraintes
  de la colonne l'autorisent.

Une clé étrangère non nulle doit correspondre à une
valeur existante dans la clé référencée.

#### Exemple de relation entre deux tables

Table Departments :

| department_id (PK) | department_name |
|---|---|
| 1 | IT |
| 2 | Marketing |

Table Employees :

| employee_id (PK) | first_name | department_id (FK) |
|---|---|---|
| 101 | Alice | 1 |
| 102 | Paul | 2 |
| 103 | Emma | 1 |

Plusieurs employés peuvent appartenir au même département.

Cependant, il n'est pas possible d'attribuer un employé
au département 5 si celui-ci n'existe pas dans la table
Departments.

#### Schéma de la relation

```mermaid
erDiagram
    DEPARTMENTS ||--o{ EMPLOYEES : contient

    DEPARTMENTS {
        int department_id PK
        string department_name
    }

    EMPLOYEES {
        int employee_id PK
        string first_name
        int department_id FK
    }
```

#### Une analogie du quotidien

Une clé primaire peut être comparée à un numéro de carte
d'identité : elle permet d'identifier une personne de
manière unique, même si plusieurs personnes portent
le même nom.

Une clé étrangère peut être comparée à un numéro de client
figurant sur une facture. Ce numéro permet de retrouver
les informations du client sans avoir à les recopier
sur chaque facture.

#### Application dans notre projet

Dans le Job 8, on a utilisé des clés primaires et étrangères
pour établir les relations entre les tables Employees,
Departments et Projects.

Une particularité de cette modélisation est l'existence
d'une dépendance circulaire :

- Chaque employé peut appartenir à un département.
- Chaque département peut avoir un employé comme responsable.

```mermaid
flowchart LR
    A[Employees] -->|department_id FK| B[Departments]
    B -->|department_head FK| A
    C[Projects] -->|department_id FK| B
```

Pour gérer cette dépendance, on a d'abord créé les tables,
puis ajouté la contrainte de clé étrangère manquante
à l'aide de la commande ALTER TABLE.

Lors de l'insertion des données, les départements ont
initialement été créés sans responsable. Après l'insertion
des employés, on a attribué les responsables aux départements.

Cette démarche permet de respecter les contraintes
d'intégrité référentielle.

### G. Les propriétés ACID

Les propriétés ACID sont quatre principes qui permettent
de garantir la fiabilité des transactions dans une base
de données.

Une transaction est un ensemble d'opérations qui constitue
une unité logique de travail.

ACID est un acronyme correspondant aux propriétés suivantes :

- Atomicité (Atomicity).
- Cohérence (Consistency).
- Isolation (Isolation).
- Durabilité (Durability).

#### Atomicité

L'atomicité garantit qu'une transaction est exécutée
entièrement ou pas du tout.

Si une opération échoue, l'ensemble des modifications
effectuées pendant la transaction est annulé.

**Exemple :** lors d'un virement bancaire de 100 euros,
il faut débiter le compte de l'expéditeur et créditer
celui du destinataire.

Si la deuxième opération échoue, la première doit être
annulée afin que l'argent ne disparaisse pas.

#### Cohérence

La cohérence garantit qu'une transaction fait passer
la base de données d'un état valide à un autre état valide,
en respectant les règles et les contraintes définies.

**Exemple :** si une banque interdit les soldes négatifs,
une transaction ne doit pas permettre à un client
de retirer une somme supérieure à son solde disponible.

#### Isolation

L'isolation permet de gérer les transactions simultanées
en limitant les interférences entre elles.

Le niveau d'isolation détermine quelles modifications
effectuées par une transaction peuvent être observées
par les autres transactions.

**Exemple :** si deux personnes tentent de réserver
simultanément la dernière place disponible dans un train,
une gestion appropriée des transactions doit empêcher
que cette place soit attribuée deux fois.

#### Durabilité

La durabilité garantit que les modifications d'une
transaction validée sont conservées, même en cas
de panne ou de redémarrage du système.

**Exemple :** après la confirmation d'un virement bancaire,
celui-ci doit rester enregistré même si le serveur
de la banque subit une panne électrique.

#### Illustration d'une transaction bancaire

Considérons deux comptes bancaires :

- Compte A : 500 euros.
- Compte B : 200 euros.

On souhaite transférer 100 euros du compte A vers le compte B.

```mermaid
flowchart TD
    A["État initial : A = 500 €, B = 200 €"]
    A --> B[Début de la transaction]
    B --> C[Débiter 100 € du compte A]
    C --> D[Créditer 100 € sur le compte B]
    D --> E{Transaction réussie ?}

    E -->|Oui| F[COMMIT]
    E -->|Non| G[ROLLBACK]

    F --> H["A = 400 €, B = 300 €"]
    G --> I["A = 500 €, B = 200 €"]
```

#### Exemple en SQL

```sql
START TRANSACTION;

UPDATE Accounts
SET balance = balance - 100
WHERE account_id = 1;

UPDATE Accounts
SET balance = balance + 100
WHERE account_id = 2;

COMMIT;
```

La commande START TRANSACTION marque le début de la
transaction.

La commande COMMIT valide les modifications.

En cas d'erreur, la commande ROLLBACK permet d'annuler
les modifications non validées.

Cet exemple est volontairement simplifié. Dans une
application bancaire réelle, il faudrait également
vérifier le solde disponible, l'existence des comptes
et gérer les erreurs ainsi que les accès simultanés.

#### Tableau récapitulatif

| Propriété | Principe | Exemple du quotidien |
|---|---|---|
| Atomicité | Tout ou rien | Un virement est entièrement réalisé ou annulé. |
| Cohérence | Respect des règles | Un solde ne devient pas négatif si cela est interdit. |
| Isolation | Gestion des opérations simultanées | Une place de train ne peut pas être vendue deux fois. |
| Durabilité | Conservation des modifications validées | Un paiement confirmé reste enregistré après une panne. |

### H. Les méthodes Merise et UML

Avant de développer une application ou de créer une base
de données, il est important de réfléchir à son organisation,
à son fonctionnement et aux relations entre ses différents
éléments.

Merise et UML permettent de représenter ces éléments
à l'aide de modèles et de schémas.

#### La méthode Merise

Merise est une méthode de conception et de modélisation
des systèmes d'information.

Elle permet notamment de structurer les données et de
définir les relations entre elles avant leur implémentation
dans une base de données.

Merise distingue plusieurs niveaux de modélisation :

| Niveau | Signification | Objectif |
|---|---|---|
| MCD | Modèle Conceptuel de Données | Identifier les entités, leurs attributs et leurs associations. |
| MLD | Modèle Logique de Données | Traduire le modèle conceptuel en une structure logique, par exemple relationnelle. |
| MPD | Modèle Physique de Données | Définir l'implémentation concrète dans un SGBD. |

#### Exemple d'utilisation de Merise

Considérons une bibliothèque qui souhaite gérer ses livres
et ses auteurs.

Un auteur peut écrire plusieurs livres et un livre peut
être écrit par plusieurs auteurs.

**1. Modèle Conceptuel de Données (MCD)**

On identifie les entités Auteur et Livre ainsi que
l'association Écrire.

```mermaid
flowchart LR
    A["AUTEUR<br/>Identifiant<br/>Nom"]
    B([Écrire])
    C["LIVRE<br/>Identifiant<br/>Titre"]

    A ---|0,N| B
    B ---|1,N| C
```

Les cardinalités indiquent le nombre minimal et maximal
de participations à une association.

**2. Modèle Logique de Données (MLD)**

L'association entre les auteurs et les livres est
représentée par une table intermédiaire.

```mermaid
erDiagram
    AUTEUR ||--o{ ECRIRE : participe
    LIVRE ||--|{ ECRIRE : concerne

    AUTEUR {
        int auteur_id PK
        string nom
    }

    LIVRE {
        int livre_id PK
        string titre
    }

    ECRIRE {
        int auteur_id PK, FK
        int livre_id PK, FK
    }
```

**3. Modèle Physique de Données (MPD)**

On traduit le modèle logique en instructions SQL adaptées
au SGBD choisi.

```sql
CREATE TABLE Auteur (
    auteur_id INT PRIMARY KEY,
    nom VARCHAR(100)
);

CREATE TABLE Livre (
    livre_id INT PRIMARY KEY,
    titre VARCHAR(200)
);

CREATE TABLE Ecrire (
    auteur_id INT,
    livre_id INT,
    PRIMARY KEY (auteur_id, livre_id),
    FOREIGN KEY (auteur_id) REFERENCES Auteur(auteur_id),
    FOREIGN KEY (livre_id) REFERENCES Livre(livre_id)
);
```

#### UML (Unified Modeling Language)

UML est un langage de modélisation graphique standardisé
permettant de représenter la structure et le comportement
d'un système informatique.

Contrairement à Merise, UML n'est pas une méthode de
conception à proprement parler, mais un langage de
modélisation.

Il est notamment utilisé dans le développement de
logiciels et la programmation orientée objet.

#### Les principaux diagrammes UML

| Diagramme | Utilité |
|---|---|
| Diagramme de classes | Représenter les classes, leurs attributs, leurs méthodes et leurs relations. |
| Diagramme de cas d'utilisation | Représenter les interactions entre les utilisateurs et le système. |
| Diagramme de séquence | Représenter les échanges entre les différents éléments du système dans le temps. |
| Diagramme d'activité | Représenter les étapes et les décisions d'un processus. |

#### Exemple de diagramme de classes

Considérons une application de gestion de bibliothèque.

```mermaid
classDiagram
    class Livre {
        +int identifiant
        +string titre
        +bool disponible
        +emprunter()
        +retourner()
    }

    class Lecteur {
        +int identifiant
        +string nom
        +consulterLivres()
    }

    class Emprunt {
        +date dateEmprunt
        +date dateRetour
        +enregistrer()
    }

    Lecteur "1" -- "0..*" Emprunt
    Livre "1" -- "0..*" Emprunt
```

Ce diagramme représente les différents objets manipulés
par l'application, leurs caractéristiques et leurs
fonctionnalités.

#### Application UML à notre projet CarbonFootprint

Un diagramme de séquence permet de représenter les
interactions entre l'utilisateur, l'application Flask
et la base de données MySQL.

```mermaid
sequenceDiagram
    actor U as Utilisateur
    participant F as Flask
    participant B as MySQL

    U->>F: Sélection du pays et de la puissance
    F->>B: Requête SQL
    B-->>F: Mix électrique du pays
    F->>F: Calcul des émissions de CO2
    F->>F: Calcul du nombre d'arbres
    F-->>U: Affichage des résultats et graphiques
```

#### Comparaison entre Merise et UML

| Critère | Merise | UML |
|---|---|---|
| Nature | Méthode de conception | Langage de modélisation |
| Objectif | Concevoir des systèmes d'information | Modéliser des systèmes informatiques |
| Approche | Séparation des données et des traitements | Notamment orientée objet |
| Représentations | MCD, MLD, MPD | Classes, séquences, activités, etc. |
| Exemple d'utilisation | Conception d'une base de données relationnelle | Conception d'une application logicielle |

#### Une analogie du quotidien

On peut comparer la modélisation informatique à la
construction d'une maison.

Merise permet notamment de concevoir le plan de la maison,
d'organiser les pièces et de définir leurs relations.

UML permet également de représenter les éléments de la
maison, mais aussi de décrire son fonctionnement :
comment les habitants interagissent avec les équipements,
comment les portes s'ouvrent ou comment fonctionne
le système de chauffage.

Ces représentations permettent d'anticiper les problèmes
avant de commencer la construction ou le développement.

### I. Le langage SQL

SQL (Structured Query Language) est un langage permettant
de définir, d'interroger et de manipuler les données
d'une base de données relationnelle.

Il s'agit principalement d'un langage déclaratif :
l'utilisateur indique le résultat qu'il souhaite obtenir,
sans nécessairement préciser toutes les étapes permettant
de l'obtenir.

Le SGBD se charge de déterminer comment exécuter la requête.

#### Les principales catégories de commandes SQL

Les commandes SQL peuvent être regroupées en plusieurs
catégories selon leur fonction.

| Catégorie | Signification | Fonction | Commandes |
|---|---|---|---|
| DDL | Data Definition Language | Définir la structure des données | CREATE, ALTER, DROP |
| DML | Data Manipulation Language | Manipuler les données | INSERT, UPDATE, DELETE |
| DQL | Data Query Language | Interroger les données | SELECT |
| DCL | Data Control Language | Gérer les droits d'accès | GRANT, REVOKE |
| TCL | Transaction Control Language | Gérer les transactions | COMMIT, ROLLBACK, SAVEPOINT |

#### Les commandes et clauses les plus utilisées

| Commande ou clause | Fonction |
|---|---|
| SELECT | Sélectionner des données |
| FROM | Indiquer la table à interroger |
| WHERE | Filtrer les lignes selon une condition |
| DISTINCT | Éliminer les doublons du résultat |
| ORDER BY | Trier les résultats |
| GROUP BY | Regrouper les données |
| HAVING | Filtrer les groupes |
| LIMIT | Limiter le nombre de résultats |
| JOIN | Combiner les données de plusieurs tables |
| INSERT INTO | Ajouter des enregistrements |
| UPDATE | Modifier des enregistrements |
| DELETE | Supprimer des enregistrements |
| CREATE TABLE | Créer une table |
| ALTER TABLE | Modifier la structure d'une table |
| DROP TABLE | Supprimer une table |
| CREATE VIEW | Créer une vue |

#### Les fonctions d'agrégation

Les fonctions d'agrégation permettent d'effectuer un calcul
sur un ensemble de valeurs et d'obtenir un résultat
synthétique.

| Fonction | Description |
|---|---|
| COUNT() | Compter les lignes ou les valeurs non nulles |
| SUM() | Calculer une somme |
| AVG() | Calculer une moyenne |
| MIN() | Déterminer la valeur minimale |
| MAX() | Déterminer la valeur maximale |

#### Exemple de requête SQL

On souhaite connaître le nombre d'employés par département.

```sql
SELECT department_name, COUNT(employee_id) AS employee_count
FROM Departments
JOIN Employees
    ON (Departments.department_id = Employees.department_id)
GROUP BY department_name
ORDER BY employee_count DESC;
```

Cette requête permet de :

1. Combiner les informations des deux tables.
2. Regrouper les employés par département.
3. Compter les employés de chaque groupe.
4. Trier les résultats par ordre décroissant.

#### Les jointures SQL

Une jointure permet de combiner les données de plusieurs
tables à partir d'une condition, généralement fondée
sur une relation entre leurs colonnes.

Pour illustrer les différentes jointures, considérons
deux tables simplifiées.

Table Employees :

| employee_id | first_name | department_id |
|---|---|---|
| 1 | Alice | 10 |
| 2 | Paul | 20 |
| 3 | Emma | NULL |

Table Departments :

| department_id | department_name |
|---|---|
| 10 | IT |
| 20 | Marketing |
| 30 | Finance |

Emma n'est affectée à aucun département et le département
Finance ne possède aucun employé.

#### INNER JOIN

La jointure interne conserve uniquement les lignes
possédant une correspondance dans les deux tables.

```sql
SELECT first_name, department_name
FROM Employees
INNER JOIN Departments
    ON (Employees.department_id = Departments.department_id);
```

Résultat :

| first_name | department_name |
|---|---|
| Alice | IT |
| Paul | Marketing |

#### LEFT JOIN

La jointure gauche conserve toutes les lignes de la table
de gauche, même lorsqu'aucune correspondance n'existe
dans la table de droite.

Les valeurs manquantes sont représentées par NULL.

```sql
SELECT first_name, department_name
FROM Employees
LEFT JOIN Departments
    ON (Employees.department_id = Departments.department_id);
```

Résultat :

| first_name | department_name |
|---|---|
| Alice | IT |
| Paul | Marketing |
| Emma | NULL |

#### RIGHT JOIN

La jointure droite conserve toutes les lignes de la table
de droite, même lorsqu'aucune correspondance n'existe
dans la table de gauche.

```sql
SELECT first_name, department_name
FROM Employees
RIGHT JOIN Departments
    ON (Employees.department_id = Departments.department_id);
```

Résultat :

| first_name | department_name |
|---|---|
| Alice | IT |
| Paul | Marketing |
| NULL | Finance |

#### FULL OUTER JOIN

La jointure externe complète conserve toutes les lignes
des deux tables, qu'elles possèdent ou non une
correspondance.

Résultat attendu :

| first_name | department_name |
|---|---|
| Alice | IT |
| Paul | Marketing |
| Emma | NULL |
| NULL | Finance |

MySQL ne prend pas directement en charge la syntaxe
FULL OUTER JOIN.

On peut reproduire son comportement en combinant
un LEFT JOIN et un RIGHT JOIN à l'aide de UNION ALL.

```sql
SELECT first_name, department_name
FROM Employees
LEFT JOIN Departments
    ON (Employees.department_id = Departments.department_id)

UNION ALL

SELECT first_name, department_name
FROM Employees
RIGHT JOIN Departments
    ON (Employees.department_id = Departments.department_id)
WHERE Employees.employee_id IS NULL;
```

#### CROSS JOIN

Le CROSS JOIN produit le produit cartésien de deux tables,
c'est-à-dire toutes les combinaisons possibles entre
leurs lignes.

```sql
SELECT first_name, department_name
FROM Employees
CROSS JOIN Departments;
```

Si la première table contient 3 lignes et la seconde
3 lignes, le résultat contient 9 lignes.

#### SELF JOIN

Une auto-jointure consiste à joindre une table avec
elle-même en utilisant des alias.

Elle permet, par exemple, de comparer des employés
appartenant au même département ou de représenter
des relations hiérarchiques.

#### Schéma récapitulatif des jointures

```mermaid
flowchart TD
    A[Jointures SQL]

    A --> B[INNER JOIN]
    A --> C[LEFT JOIN]
    A --> D[RIGHT JOIN]
    A --> E[FULL OUTER JOIN]
    A --> F[CROSS JOIN]
    A --> G[SELF JOIN]

    B --> H[Correspondances uniquement]
    C --> I[Toutes les lignes de gauche]
    D --> J[Toutes les lignes de droite]
    E --> K[Toutes les lignes des deux tables]
    F --> L[Toutes les combinaisons]
    G --> M[Jointure avec la même table]
```

#### Une analogie du quotidien

Imaginons deux listes : une liste d'étudiants et une
liste de clubs sportifs auxquels ils peuvent appartenir.

- INNER JOIN : retrouver les étudiants inscrits dans un club.
- LEFT JOIN : retrouver tous les étudiants, même ceux
  qui ne sont inscrits dans aucun club.
- RIGHT JOIN : retrouver tous les clubs, même ceux
  qui ne possèdent aucun étudiant inscrit.
- FULL OUTER JOIN : retrouver tous les étudiants et
  tous les clubs, avec ou sans correspondance.
- CROSS JOIN : imaginer toutes les inscriptions possibles
  entre les étudiants et les clubs.

Les jointures permettent ainsi de croiser des informations
provenant de différentes sources.

#### Application dans notre projet

Tout au long des Jobs 1 à 9, on a utilisé SQL pour :

- Sélectionner, filtrer et trier des données.
- Effectuer des calculs statistiques.
- Comparer des pays et des régions du monde.
- Manipuler les résultats de matchs de football.
- Créer et modifier des tables relationnelles.
- Définir des contraintes d'intégrité.
- Combiner plusieurs tables à l'aide de jointures.
- Utiliser des sous-requêtes et des expressions CASE.
- Créer des vues et des expressions de table communes (CTE).

Dans le Big Job CarbonFootprint, SQL a également permis
d'analyser les sources de production d'électricité et
de calculer leur contribution aux émissions de CO2.

## Environnement technique

Le projet a été réalisé à l'aide de plusieurs outils
et technologies permettant de gérer, d'analyser et
de visualiser les données.

### Technologies utilisées

| Technologie | Utilisation dans le projet |
|---|---|
| SQL | Interrogation, manipulation et analyse des données |
| DuckDB | Exploration initiale des données |
| MySQL | Gestion des bases de données relationnelles |
| Python | Importation des données et développement de l'application |
| Pandas | Lecture et manipulation des fichiers CSV |
| PyMySQL | Communication entre Python et MySQL |
| SQLAlchemy | Importation des premiers jeux de données dans MySQL |
| Flask | Développement de l'application web |
| Jinja2 | Génération dynamique des pages HTML |
| HTML | Structure de l'interface web |
| CSS | Mise en forme de l'interface |
| JavaScript | Interactivité de l'application |
| Chart.js | Visualisation graphique des données |
| Python-dotenv | Gestion des variables d'environnement |
| Visual Studio Code | Environnement de développement |
| SQLTools | Exécution des requêtes SQL depuis VS Code |
| Git et GitHub | Gestion des versions du projet |

### Bases de données

Le projet repose sur deux bases de données MySQL :

- **hello_dbms** : utilisée pour les exercices SQL
  des Jobs 1 à 9.
- **CarbonFootprint** : utilisée pour le calculateur
  d'empreinte carbone.

### Architecture générale du projet

```mermaid
flowchart TD
    A[Fichiers CSV] --> B[Scripts Python]
    B --> C[(MySQL)]

    C --> D[(hello_dbms)]
    C --> E[(CarbonFootprint)]

    D --> F[Jobs 1 à 9]
    F --> G[Analyses SQL]

    E <--> H[Application Flask]
    H --> I[HTML - CSS - JavaScript]
    I --> J[Visualisations Chart.js]
    J --> K[Utilisateur]
```

### Choix techniques

MySQL a été retenu comme SGBD principal afin de répondre
aux besoins de modélisation relationnelle et de gestion
des contraintes d'intégrité du projet.

Python permet d'automatiser l'importation des données
et d'effectuer les calculs nécessaires à l'application.

Flask permet de relier la base de données à une interface
web interactive, accessible depuis un navigateur.

Les identifiants de connexion à MySQL sont stockés
dans un fichier .env exclu du dépôt Git afin de ne pas
exposer les informations confidentielles.

## Travaux réalisés : Jobs 1 à 9

Les neuf Jobs constituent une progression dans
l'apprentissage du langage SQL, depuis les requêtes
simples jusqu'à la conception de bases de données
relationnelles et l'analyse de données.

### Jeux de données utilisés

| Table | Description |
|---|---|
| world | Données géographiques, démographiques et économiques des pays du monde |
| nobel | Lauréats des prix Nobel, années et disciplines |
| game | Informations sur les matchs de football |
| goal | Informations sur les buts marqués |
| eteam | Informations sur les équipes de football |
| Employees | Informations sur les employés d'une entreprise |
| Departments | Informations sur les départements de l'entreprise |
| Projects | Informations sur les projets de l'entreprise |

### Progression des exercices

| Job | Objectif principal | Notions abordées |
|---|---|---|
| Job 1 | Découverte et interrogation des données | SELECT, FROM, WHERE |
| Job 2 | Recherche et filtrage des données | LIKE, opérateurs logiques, conditions |
| Job 3 | Création et manipulation de tables | CREATE TABLE, INSERT, types de données |
| Job 4 | Exploration des prix Nobel | Filtrage, conditions multiples, tri |
| Job 5 | Comparaison des données entre pays | Sous-requêtes, comparaisons |
| Job 6 | Analyse statistique des données | SUM, AVG, COUNT, GROUP BY, HAVING |
| Job 7 | Analyse des matchs de football | Jointures, agrégations, relations entre tables |
| Job 8 | Modélisation d'une entreprise | Clés primaires, clés étrangères, contraintes d'intégrité |
| Job 9 | Analyse exploratoire des données mondiales | Vues, conversion de types, CASE, indicateurs statistiques |

### Analyse exploratoire : Job 9

Le dernier Job a permis d'approfondir l'analyse
du jeu de données world à travers sept variables :

- Le taux d'alphabétisation.
- Le solde migratoire.
- Le taux de natalité.
- Le taux de mortalité.
- Le taux de mortalité infantile.
- La proportion de terres arables.
- La proportion de terres consacrées aux cultures permanentes.

Une vue SQL nommée world_clean a été créée afin
de convertir les valeurs textuelles en valeurs numériques
et de faciliter les calculs, sans modifier les données
de la table originale.

Les analyses ont notamment porté sur :

- Les différences de taux d'alphabétisation entre régions.
- Les pays présentant les soldes migratoires les plus
  élevés et les plus faibles.
- L'accroissement naturel de la population.
- La relation entre l'alphabétisation et la mortalité infantile.
- La proportion de terres cultivées selon les pays
  et les régions.

### Difficultés rencontrées et solutions apportées

| Difficulté | Solution |
|---|---|
| Valeurs numériques stockées sous forme de texte | Conversion des types avec CAST |
| Séparateurs décimaux sous forme de virgules | Utilisation de REPLACE |
| Valeurs manquantes | Utilisation de NULLIF et traitement des valeurs NULL |
| Dépendance circulaire entre deux tables | Création progressive des contraintes avec ALTER TABLE |
| Limitations de DuckDB pour certaines modifications de contraintes | Migration vers MySQL |

### Compétences développées

```mermaid
flowchart TD
    A[Apprentissage du SQL]

    A --> B[Interrogation des données]
    A --> C[Analyse statistique]
    A --> D[Modélisation relationnelle]
    A --> E[Préparation des données]

    B --> F[Exploitation des données]
    C --> F
    D --> F
    E --> F

    F --> G[Application CarbonFootprint]
```

Ces exercices ont permis de mettre en pratique les notions
étudiées dans la veille technologique et de développer
les compétences nécessaires à la réalisation d'une
application exploitant une base de données relationnelle.

## Big Job : Calculateur d'empreinte carbone

### Contexte et objectif

La production d'électricité représente une source
d'émissions de gaz à effet de serre dont l'importance
varie selon les ressources énergétiques utilisées.

L'objectif de ce mini-projet est de développer une
application web permettant d'estimer l'empreinte carbone
associée à la production d'électricité selon le mix
électrique d'un pays ou d'une région du monde.

L'application permet également d'estimer les émissions
annuelles associées à une puissance électrique donnée
et le nombre d'arbres nécessaires pour absorber une
quantité équivalente de CO2.

### Présentation du jeu de données

Le jeu de données contient la répartition des sources
de production d'électricité en 2015.

La base de données CarbonFootprint est composée de
deux tables :

| Table | Description | Nombre de lignes |
|---|---|---:|
| Country | Mix électrique par pays | 141 |
| World | Mix électrique par région et à l'échelle mondiale | 8 |

Les six sources d'énergie étudiées sont :

- Le charbon.
- Le gaz naturel.
- Le pétrole.
- L'hydroélectricité.
- Les énergies renouvelables.
- L'énergie nucléaire.

### Analyse des données avec SQL

L'analyse du mix électrique mondial en 2015 montre
que les énergies fossiles représentent 66,4 % de la
production mondiale d'électricité.

| Source d'énergie | Part mondiale |
|---|---:|
| Charbon | 40,7 % |
| Gaz naturel | 21,6 % |
| Hydroélectricité | 16,2 % |
| Nucléaire | 10,6 % |
| Énergies renouvelables | 6,0 % |
| Pétrole | 4,1 % |

Le charbon constitue la principale source de production
d'électricité à l'échelle mondiale.

Cependant, la dépendance aux énergies fossiles varie
considérablement selon les régions.

| Région | Part des énergies fossiles |
|---|---:|
| Moyen-Orient et Afrique du Nord | 96,3 % |
| Asie du Sud | 80,0 % |
| Asie de l'Est et Pacifique | 76,3 % |
| Afrique subsaharienne | 64,3 % |
| Amérique du Nord | 61,3 % |
| Europe et Asie centrale | 49,7 % |
| Amérique latine et Caraïbes | 43,1 % |

L'écart entre les deux régions extrêmes atteint
53,2 points de pourcentage.

Certains pays dépendent entièrement des énergies
fossiles, mais leur mix électrique peut être très différent.

Par exemple, le Botswana utilise principalement du
charbon, tandis que le Qatar et le Turkménistan utilisent
uniquement du gaz naturel.

Une même dépendance aux énergies fossiles n'implique
donc pas nécessairement la même intensité carbone.

### Méthodologie de calcul

#### 1. Facteurs d'émission

Les calculs reposent sur les facteurs d'émission médians
issus des données du GIEC de 2014 fournies dans l'énoncé.

| Source | Minimum | Médiane | Maximum |
|---|---:|---:|---:|
| Charbon | 740 | 820 | 910 |
| Gaz naturel | 410 | 490 | 650 |
| Pétrole | 620 | 740 | 890 |
| Hydroélectricité | 1 | 24 | 2200 |
| Renouvelable (solaire) | 26 | 41 | 60 |
| Nucléaire | 3,7 | 12 | 110 |

Les valeurs sont exprimées en grammes d'équivalent CO2
par kilowattheure (gCO2e/kWh).

#### 2. Contribution de chaque source

Soit $p_i$ le pourcentage d'utilisation d'une source
d'énergie et $f_i$ son facteur d'émission médian.

Sa contribution à l'intensité carbone du mix électrique
est donnée par :

$$
C_i = \frac{p_i}{100} \times f_i
$$

#### 3. Intensité carbone totale

L'intensité carbone totale correspond à la somme
des contributions des six sources d'énergie.

$$
I = \sum_{i=1}^{6} C_i
$$

Le résultat est exprimé en gCO2e/kWh.

La part relative de chaque source dans les émissions
totales peut également être calculée :

$$
R_i = \frac{C_i}{I} \times 100
$$

Cette proportion est définie lorsque l'intensité
carbone totale est strictement positive.

#### 4. Émissions annuelles

Pour une puissance électrique constante $P$, exprimée
en kilowatts, les émissions annuelles sont estimées
à l'aide de la formule suivante :

$$
E = \frac{I}{1000} \times 24 \times 365 \times P
$$

La division par 1000 permet de convertir les grammes
en kilogrammes.

Le résultat est exprimé en kgCO2e par an.

#### 5. Estimation du nombre d'arbres

En supposant qu'un arbre absorbe environ 25 kg de CO2
par an, le nombre d'arbres nécessaires est estimé par :

$$
N = \left\lceil \frac{E}{25} \right\rceil
$$

Le résultat est arrondi à l'entier supérieur afin
d'obtenir un nombre entier d'arbres.

### Exemple de calcul : Albanie

En 2015, le mix électrique de l'Albanie est composé
à 100 % d'hydroélectricité selon le jeu de données.

Pour une puissance électrique constante de 1 kW :

**Intensité carbone :**

$$
I = \frac{100}{100} \times 24 = 24
$$

**Émissions annuelles :**

$$
E = 0,024 \times 24 \times 365 \times 1
= 210,24
$$

**Nombre d'arbres :**

$$
N = \left\lceil \frac{210,24}{25} \right\rceil = 9
$$

| Indicateur | Résultat |
|---|---:|
| Intensité carbone | 24 gCO2e/kWh |
| Émissions annuelles | 210,24 kgCO2e |
| Nombre d'arbres estimé | 9 |

### Fonctionnalités de l'application

L'application web développée avec Flask permet de :

- Consulter le contexte et les observations de l'analyse.
- Visualiser un aperçu du jeu de données.
- Sélectionner un pays ou une région du monde.
- Spécifier une puissance électrique en kW.
- Visualiser la répartition des sources d'énergie.
- Comparer la contribution carbone de chaque source.
- Calculer l'intensité carbone totale.
- Estimer les émissions annuelles.
- Estimer le nombre d'arbres nécessaires.

### Aperçu de l'application

![Calculateur d'empreinte carbone](images/carbonfootprint.jpeg)

### Architecture de l'application

```mermaid
flowchart TD
    A[Utilisateur] --> B[Interface web]
    B --> C[Flask - app.py]
    C --> D[database.py]
    D <--> E[(MySQL - CarbonFootprint)]
    D --> C
    C --> F[Calcul des émissions]
    F --> G[Calcul des émissions annuelles]
    G --> H[Estimation du nombre d'arbres]
    H --> I[Template Jinja2]
    I --> J[Tableaux et graphiques Chart.js]
    J --> A
```

### Organisation des fichiers de l'application

| Fichier | Rôle |
|---|---|
| jobs/Big_Job.sql | Création des tables et analyse SQL |
| data/import_carbon_data.py | Importation des données dans MySQL |
| carbon_app/app.py | Gestion des requêtes web et calculs |
| carbon_app/database.py | Connexion à MySQL et récupération des données |
| carbon_app/templates/index.html | Structure et contenu dynamique de l'interface |
| carbon_app/static/style.css | Mise en forme de l'application |
| carbon_app/.env | Paramètres confidentiels de connexion |

### Limites du modèle

Les résultats doivent être interprétés comme des
estimations et non comme des mesures exactes.

- Les données du mix électrique datent de 2015 et ne
  représentent pas nécessairement la situation actuelle.
- Les facteurs d'émission utilisés sont des valeurs
  médianes et peuvent varier selon les technologies.
- Le facteur d'émission du solaire est utilisé pour
  représenter l'ensemble de la catégorie renouvelable.
- Les pourcentages du jeu de données ne totalisent
  pas toujours exactement 100 %. Les valeurs originales
  ont été conservées sans normalisation.
- La puissance électrique est supposée constante
  pendant les 8760 heures de l'année.
- L'absorption annuelle de CO2 par un arbre dépend
  notamment de son espèce, de son âge et de son environnement.
- La plantation d'arbres ne constitue pas une compensation
  immédiate ni une garantie de neutralité carbone.

L'application possède avant tout une vocation pédagogique :
elle permet de comprendre l'influence du mix électrique
sur les émissions de gaz à effet de serre.

## Installation et utilisation

### Prérequis

Avant d'exécuter le projet, il est nécessaire de disposer
des outils suivants :

- Python 3.
- MySQL Server.
- Git.
- Un navigateur web.
- Un éditeur de code, par exemple Visual Studio Code.

### 1. Cloner le dépôt GitHub

```bash
git clone URL_DU_DEPOT
cd hello-dbms
```

### 2. Créer un environnement virtuel

```bash
python -m venv venv
```

Activation sous Windows (PowerShell) :

```powershell
.\venv\Scripts\Activate.ps1
```

Activation sous Linux ou macOS :

```bash
source venv/bin/activate
```

### 3. Installer les dépendances

```bash
python -m pip install -r requirements.txt
```

### 4. Initialiser la base de données des exercices

Depuis MySQL, créer la base de données :

```sql
CREATE DATABASE IF NOT EXISTS hello_dbms;
```

Importer les fichiers CSV correspondant aux exercices :

```bash
python data/import_data.py
```

Le mot de passe MySQL sera demandé lors de l'exécution
du script.

Les fichiers SQL des Jobs peuvent ensuite être exécutés
dans l'ordre, en sélectionnant la base hello_dbms.

### 5. Initialiser la base CarbonFootprint

Exécuter les instructions de création de la base
CarbonFootprint et de ses tables présentes dans
le fichier jobs/Big_Job.sql.

Importer ensuite les données :

```bash
python data/import_carbon_data.py
```

Une fois les données importées, les requêtes d'analyse
du fichier jobs/Big_Job.sql peuvent être exécutées.

### 6. Configurer la connexion à MySQL

Créer un fichier .env dans le dossier carbon_app
avec les paramètres suivants :

```env
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=votre_mot_de_passe
DB_NAME=CarbonFootprint
```

Le fichier .env contient des informations confidentielles.
Il ne doit pas être publié sur GitHub.

### 7. Lancer l'application Flask

Depuis la racine du projet :

```bash
cd carbon_app
python app.py
```

Ouvrir ensuite l'adresse suivante dans un navigateur :

http://127.0.0.1:5000

Une connexion Internet est nécessaire pour charger
la bibliothèque Chart.js utilisée par les graphiques.

### 8. Utiliser le calculateur

1. Sélectionner un pays ou une région du monde.
2. Choisir la puissance électrique en kW.
3. Lancer le calcul.
4. Consulter les graphiques, les contributions carbone,
   les émissions annuelles et le nombre d'arbres estimé.

## Conclusion

Ce projet a permis de comprendre le rôle fondamental
des données et des systèmes de gestion de bases de
données dans le domaine de la Data Science et de
l'intelligence artificielle.

La veille technologique a permis d'acquérir les
connaissances théoriques nécessaires à la compréhension
des différents modèles de stockage, des bases de données
relationnelles et du langage SQL.

Les exercices pratiques ont ensuite permis de mettre
en application ces connaissances à travers l'exploration,
la préparation, la manipulation et l'analyse de
différents jeux de données.

Le développement du calculateur d'empreinte carbone
a permis de réunir ces compétences dans une application
concrète, en combinant SQL, Python, Flask et des outils
de visualisation.

Ce projet montre également que la qualité des données,
le choix des outils et la pertinence des hypothèses
sont essentiels pour obtenir des résultats fiables
et interprétables.

Au-delà de l'apprentissage du langage SQL, ce travail
constitue une étape importante dans la compréhension
du cycle de vie des données, depuis leur stockage
jusqu'à leur exploitation dans une application destinée
à l'utilisateur final.   

## Sources et références

### Données et systèmes de stockage

- [IBM — Data Warehouse, Data Lake et Data Lakehouse](https://www.ibm.com/think/topics/data-warehouse-vs-data-lake-vs-data-lakehouse)

### Bases de données et langage SQL

- [MySQL — Documentation officielle](https://dev.mysql.com/doc/refman/8.4/en/)
- [MySQL — Jointures SQL](https://dev.mysql.com/doc/refman/8.4/en/join.html)
- [DuckDB — Documentation officielle](https://duckdb.org/docs/)
- [PostgreSQL — Documentation officielle](https://www.postgresql.org/docs/)
- [MongoDB — Documentation officielle](https://www.mongodb.com/docs/)
- [SQLite — Documentation officielle](https://www.sqlite.org/docs.html)

### Modélisation informatique

- [Object Management Group — UML](https://www.omg.org/uml/)
- [Mermaid — Documentation](https://mermaid.js.org/)

### Développement de l'application

- [Python — Documentation officielle](https://docs.python.org/3/)
- [Pandas — Documentation](https://pandas.pydata.org/docs/)
- [Flask — Documentation](https://flask.palletsprojects.com/)
- [PyMySQL — Documentation](https://pymysql.readthedocs.io/)
- [SQLAlchemy — Documentation](https://docs.sqlalchemy.org/)
- [Chart.js — Documentation](https://www.chartjs.org/docs/)

### Empreinte carbone et production d'électricité

- GIEC (2014). Climate Change 2014: Mitigation of Climate Change.
  Working Group III, Fifth Assessment Report, Annex III.
  [Technology-specific Cost and Performance Parameters](https://www.ipcc.ch/site/assets/uploads/2018/02/ipcc_wg3_ar5_annex-iii.pdf)

### Jeux de données et ressources pédagogiques

- Énoncé du projet Hello DBMS — La Plateforme.
- Fichiers CSV fournis dans le cadre du projet.
- Jeu de données CarbonFootprint — Mix électrique de 2015.

## Lexique simplifié

| Terme | Définition simplifiée |
|---|---|
| ACID | Ensemble de propriétés garantissant la fiabilité des transactions. |
| Agrégation | Calcul permettant de résumer plusieurs valeurs. |
| Algorithme | Ensemble d'étapes permettant de résoudre un problème. |
| Attribut | Caractéristique d'une entité ou d'un objet. |
| Base de données | Ensemble organisé d'informations. |
| Cardinalité | Nombre minimal et maximal de participations à une association. |
| Clé étrangère (FK) | Identifiant permettant de faire référence à un enregistrement. |
| Clé primaire (PK) | Identifiant unique d'un enregistrement. |
| Contrainte | Règle que les données doivent respecter. |
| CSV | Format de fichier permettant de stocker des données tabulaires. |
| Data Lake | Espace de stockage de grandes quantités de données, souvent brutes. |
| Data Warehouse | Entrepôt de données organisé pour faciliter les analyses. |
| Dataset | Ensemble de données. |
| Donnée | Élément brut pouvant être traité et analysé. |
| Enregistrement | Ligne d'une table contenant plusieurs informations. |
| Entité | Élément du monde réel que l'on souhaite représenter. |
| Facteur d'émission | Quantité de gaz à effet de serre associée à une unité d'activité. |
| Intégrité des données | Respect des règles garantissant la validité et la cohérence des données. |
| Jointure | Opération permettant de combiner les données de plusieurs tables. |
| JSON | Format permettant de représenter des données structurées. |
| Lakehouse | Architecture combinant des caractéristiques du Data Lake et du Data Warehouse. |
| Merise | Méthode de conception des systèmes d'information. |
| Mix électrique | Répartition des différentes sources de production d'électricité. |
| NoSQL | Famille de bases de données utilisant des modèles non relationnels. |
| NULL | Indication de l'absence d'une valeur. |
| Redondance | Répétition d'une même information. |
| Requête | Instruction adressée à une base de données. |
| Schéma | Description de l'organisation et de la structure des données. |
| SGBD | Logiciel permettant de gérer une base de données. |
| SQL | Langage permettant de définir, d'interroger et de manipuler des données. |
| Table | Structure organisant les données en lignes et en colonnes. |
| Transaction | Ensemble d'opérations formant une unité de travail. |
| UML | Langage graphique permettant de modéliser un système informatique. |
| Variable d'environnement | Paramètre de configuration accessible par un programme. |
| Vue SQL | Table virtuelle définie à partir d'une requête SQL. |