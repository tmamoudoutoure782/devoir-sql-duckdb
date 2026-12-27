# devoir-sql-duckdb
# 📊 Devoir SQL avec DuckDB

Ce dépôt contient mon travail pratique réalisé avec **DuckDB** sous **Jupyter Notebook**. L'objectif est de manipuler une base de données relationnelle composée de deux tables (`clients` et `commandes`) à travers 5 requêtes analytiques commentées.

## 📁 Contenu du dépôt

* **`devoir_lumio.sql`** : Le script SQL complet et commenté contenant la création des tables, l'insertion des données et les 5 requêtes.
* **Captures des résultats** : Les aperçus des tableaux générés lors de l'exécution de chaque requête sous Jupyter.

---

## 🔍 Aperçu des requêtes et résultats

### 1. Filtrage et tri (`SELECT` + `WHERE` + `ORDER BY`)
Affichage des commandes de la catégorie **épicerie**, classées de la plus chère à la moins chère.

![Résultat Requête 1](requete_1.png)

### 2. Jointure entre tables (`JOIN`)
Association du nom et de la zone géographique du client à chacune de ses commandes.

![Résultat Requête 2](requete_2.png)

### 3. Agrégations et filtrage de groupes (`GROUP BY` + `SUM`, `AVG` + `HAVING`)
Calcul du chiffre d'affaires total et du panier moyen par catégorie, en ne conservant que celles dépassant **5 000** au total.

![Résultat Requête 3](requete_3.png)

### 4. Requête en plusieurs étapes avec CTE (`WITH`)
Identification des meilleurs clients ayant cumulé plus de **10 000** de dépenses totales.

![Résultat Requête 4](requete_4.png)

### 5. Classement par catégorie avec fonction de fenêtrage (`WINDOW FUNCTION` - `RANK()`)
Classement des produits du plus cher au moins cher à l'intérieur de chaque catégorie.

![Résultat Requête 5](requete_5.png)

