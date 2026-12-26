---
layout: page
title: "Évaluation de la viabilité de la dette extérieure à l'aide de méthodes d'apprentissage automatique"
description: "Régression logistique, Random Forest, XGBoost et LightGBM comparés sur 40 pays (2008-2024) · Projet académique de groupe · INSEA · Python"
permalink: /projects/soutenabilite-dette/
nav: false
---

**Dans quelle mesure les méthodes de machine learning peuvent-elles être appliquées efficacement à l'analyse économique ?** Ce projet y répond à partir d'un cas concret : la soutenabilité de la dette extérieure.

<small>Projet de groupe (quatre étudiants), décembre 2025. Ma partie : l'équilibrage des données et la régression logistique polytomique. [Code sur GitHub](https://github.com/AmineElghaouti/Projet_ML_Finance).</small>

## Introduction

L'endettement extérieur permet aux pays à faible revenu de financer leur développement, mais il les fragilise lorsque son remboursement devient difficile. Repérer tôt les pays à risque est donc un enjeu important pour les gouvernements comme pour les créanciers.

Pour évaluer ce risque, le FMI et la Banque mondiale utilisent un cadre commun, qui compare la dette de chaque pays à des seuils adaptés à sa capacité d'endettement et tient compte du jugement des experts [1]. Des travaux connus ont aussi cherché des seuils de dette publique au-delà desquels la croissance ralentit [2], mais leurs résultats ont été contestés [3]. Ces débats invitent à examiner des méthodes capables de prendre en compte plusieurs variables à la fois et leurs interactions.

Ce projet étudie l'apport du machine learning à cette question. Dans quelle mesure reconnaît-il mieux qu'une régression logistique les pays dont la dette extérieure est jugée à risque par le FMI, et quelles variables contribuent le plus à ce classement ?

Pour y répondre, nous réunissons sept indicateurs de la Banque mondiale et les évaluations du FMI pour 40 pays, de 2008 à 2024. Nous comparons une régression logistique à trois méthodes : Random Forest, XGBoost et LightGBM. L'objectif n'est pas de construire un modèle parfait, mais d'évaluer l'utilité de ces méthodes pour l'analyse économique.

Nous présentons d'abord les données et la méthode, puis les résultats, avant de discuter les limites de l'étude.

## Contexte

La soutenabilité de la dette est une question centrale pour la stabilité macroéconomique et la politique budgétaire. Les approches fondées sur des seuils peuvent mal saisir certaines interactions entre variables économiques, surtout en période de tension financière.

Pour les pays à faible revenu, le FMI et la Banque mondiale classent le risque de surendettement en quatre catégories : faible, modéré, élevé et en détresse [1]. C'est ce classement que nous cherchons à retrouver. Les risques faible et modéré forment la classe « soutenable », les risques élevé et en détresse la classe « à risque ».

## Problématique

> **Dans quelle mesure le machine learning reconnaît-il mieux qu'une régression logistique les pays dont la dette extérieure est jugée à risque par le FMI, et quelles variables contribuent le plus à ce classement ?**

## Données

Les données couvrent 40 pays de 2008 à 2024, soit 680 observations (40 pays × 17 années). Une observation correspond à un pays pour une année. Le classement du risque est disponible pour 672 d'entre elles, qui forment l'échantillon étudié.

### Variables explicatives

Les sept variables explicatives viennent de la Banque mondiale [4] :

| Variable | Nom dans le code | Unité |
|---|---|---|
| Dette extérieure | `External_Debt_GDP` | % du RNB |
| Service de la dette | `Debt_Service_Exports` | % des exportations |
| Croissance du PIB réel | `GDP_Growth` | % par an |
| Solde courant | `Current_Account` | % du PIB |
| Taux de change | `Exchange_Rate` | monnaie locale par dollar |
| Transparence et lutte contre la corruption | `Corruption_Governance` | note de 1 (faible) à 6 (élevée) |
| Aide publique au développement reçue | `Net_ODA_received` | % du RNB |

Malgré son nom dans le code, `External_Debt_GDP` est exprimée en % du revenu national brut (RNB), et non du PIB.

### Variable à prédire

La variable à prédire est le classement du risque de surendettement établi par le FMI et la Banque mondiale [1]. Il est associé aux indicateurs selon le pays et l'année. Les quatre classes sont déséquilibrées :

| Classe | Observations | Part | Groupe |
|---|---|---|---|
| Risque faible (LOW) | 140 | 20,8 % | Soutenable |
| Risque modéré (MODERATE) | 261 | 38,8 % | Soutenable |
| Risque élevé (HIGH) | 202 | 30,1 % | À risque |
| En détresse (DISTRESS) | 69 | 10,3 % | À risque |

Une fois regroupées, les données comptent 401 observations soutenables (59,7 %) et 271 observations à risque (40,3 %).

## Démarche

L'analyse suit quatre temps : préparation des données, séparation temporelle, rééquilibrage de l'apprentissage, puis estimation et comparaison des modèles. Le problème est d'abord traité avec les quatre niveaux de risque, puis ramené à une classification binaire.

### 1. Préparation des données

**Valeurs manquantes.** L'échantillon compte 280 valeurs manquantes, soit 6 % des données, dont 154 pour la seule année 2024. Deux stratégies ont été envisagées :

| Stratégie | Principe | Observations conservées |
|---|---|---|
| Suppression | Retrait des lignes incomplètes | 545 sur 672 |
| **Imputation (retenue)** | Interpolation linéaire par pays, puis médiane du pays et, en dernier recours, médiane de l'échantillon | **672 sur 672** |

L'imputation est retenue, car la suppression ferait perdre 19 % des observations et près de la moitié de l'échantillon de test (58 sur 120).

**Séparation temporelle.** Les modèles sont évalués sur des années postérieures à celles de l'apprentissage, afin de se rapprocher d'une situation de prévision :

| Échantillon | Période | Observations | Part à risque |
|---|---|---|---|
| Apprentissage | 2008-2021 | 552 | 37,5 % |
| Test | 2022-2024 | 120 | 53,3 % |

**Standardisation.** Les variables sont centrées et réduites avec la moyenne et l'écart-type de l'apprentissage.

### 2. Rééquilibrage des classes

L'apprentissage ne contient que 50 cas en détresse sur 552. Nous appliquons SMOTEENN [5], qui combine la création d'observations synthétiques (SMOTE) et le retrait des observations mal entourées par leurs plus proches voisins (ENN). L'échantillon de test n'est pas modifié.

| Classe | Avant | Après |
|---|---|---|
| Faible (LOW) | 128 | 145 |
| Modéré (MODERATE) | 217 | 66 |
| Élevé (HIGH) | 157 | 128 |
| En détresse (DISTRESS) | 50 | 198 |
| **Total** | **552** | **537** |

La procédure modifie fortement la répartition : la classe modérée devient minoritaire. Après regroupement en deux classes, 60,7 % des observations d'apprentissage sont à risque.

<details style="margin-bottom: 1rem;">
<summary style="cursor: pointer; color: var(--global-theme-color);">Voir la sortie Python</summary>
<pre style="font-size: 0.8rem; padding: 0.75rem; overflow-x: auto;">
Distribution originale Train : Counter({3: 217, 1: 157, 2: 128, 0: 50})
Cible pour les minoritaires : 108
Nouvelle distribution Train : Counter({0: 198, 2: 145, 1: 128, 3: 66})

Poids résiduels (à passer au modèle) :
Classe DISTRESS : 0.68
Classe HIGH : 1.05
Classe LOW : 0.93
Classe MODERATE : 2.03

(0 = DISTRESS, 1 = HIGH, 2 = LOW, 3 = MODERATE)
</pre>
</details>

### 3. Critères d'évaluation

La classe positive est la classe « à risque ». Avec *TP* les cas à risque détectés, *FP* les fausses alertes et *FN* les cas à risque manqués :

$$\text{Précision} = \frac{TP}{TP + FP} \qquad \text{Rappel} = \frac{TP}{TP + FN} \qquad F_1 = \frac{2 \times \text{Précision} \times \text{Rappel}}{\text{Précision} + \text{Rappel}}$$

L'AUC complète ces mesures : elle évalue la capacité du modèle à ordonner les observations selon leur risque, indépendamment du seuil. Les hyperparamètres des régressions logistiques, de Random Forest et de XGBoost sont choisis par recherche bayésienne, avec une validation croisée stratifiée à cinq blocs.

### 4. Régression logistique polytomique

Ce premier modèle conserve les quatre niveaux de risque. Pour un pays *i* et une année *t* :

$$P(y_{it} = k) = \frac{\exp(\alpha_k + x_{it}^{\top}\beta_k)}{\sum_{j=1}^{4} \exp(\alpha_j + x_{it}^{\top}\beta_j)}$$

**Performance.** L'exactitude est de 45 % et le rappel moyen de 0,48. Le modèle reconnaît 7 des 19 cas en détresse.

**Interprétation.** Ce modèle sépare mal les quatre niveaux de risque. La suite de l'analyse distingue donc deux classes : « à risque » (HIGH et DISTRESS) et « soutenable » (LOW et MODERATE).

<img src="/assets/img/dette_polytomique_confusion.png" alt="Matrice de confusion de la régression logistique polytomique sur le test" style="max-width: 560px; width: 100%; border-radius: 6px; margin: 0.5rem 0;">

<small>Figure 1. Matrice de confusion de la régression polytomique, test 2022-2024.</small>

<details style="margin-bottom: 1rem;">
<summary style="cursor: pointer; color: var(--global-theme-color);">Voir la sortie Python</summary>
<pre style="font-size: 0.8rem; padding: 0.75rem; overflow-x: auto;">
Meilleurs hyperparamètres : C = 0.103, penalty = l1, class_weight = balanced
Accuracy:          0.4500
Precision (macro): 0.5074
Recall (macro):    0.4785
F1-score (macro):  0.4267

Classe      Precision  Recall  F1-score  AUC
DISTRESS    0.3500     0.3684  0.3590    0.6003
HIGH        0.8824     0.3333  0.4839    0.6530
LOW         0.1818     0.6667  0.2857    0.7230
MODERATE    0.6154     0.5455  0.5783    0.6531
</pre>
<img src="/assets/img/dette_polytomique_roc.png" alt="Courbes ROC par classe" style="max-width: 560px; width: 100%; border-radius: 6px; margin: 0.5rem 0;">
<img src="/assets/img/dette_polytomique_coefficients.png" alt="Coefficients de la régression polytomique par classe" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">
</details>

### 5. Régression logistique binomiale

Ce modèle sert de référence pour juger l'apport du machine learning :

$$P(y_{it} = 1) = \frac{1}{1 + \exp\left(-(\alpha + x_{it}^{\top}\beta)\right)}$$

Manquer un pays à risque est supposé dix fois plus coûteux qu'une fausse alerte. Le seuil de décision minimise le coût suivant :

$$\text{Coût} = 10 \times FN + 1 \times FP$$

**Performance.** Au seuil de 0,25, le modèle détecte les 64 cas à risque, mais classe aussi à risque 52 des 56 cas soutenables. Son coût est de 52, contre 56 pour une règle qui classerait toutes les observations à risque.

**Interprétation.** À ce seuil, le modèle distingue très peu les deux classes. Trois coefficients vont dans le sens attendu : le risque prédit augmente avec la dette extérieure, et diminue avec la croissance et la qualité de la gouvernance. Le modèle étant pénalisé, ces coefficients sont présentés sans test de significativité.

<details style="margin-bottom: 1rem;">
<summary style="cursor: pointer; color: var(--global-theme-color);">Voir la sortie Python</summary>
<pre style="font-size: 0.8rem; padding: 0.75rem; overflow-x: auto;">
              precision    recall  f1-score   support
  SOUTENABLE     1.0000    0.0714    0.1333        56
    À RISQUE     0.5517    1.0000    0.7111        64
    accuracy                         0.5667       120

              Feature  Coefficient
    External_Debt_GDP     2.795260
        Exchange_Rate     1.506111
           GDP_Growth    -1.202662
     Net_ODA_received     0.828531
      Current_Account     0.664777
Corruption_Governance    -0.548142
 Debt_Service_Exports     0.052550
</pre>
<img src="/assets/img/dette_binomiale.png" alt="Résultats de la régression logistique binomiale" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">
</details>

### 6. LightGBM

LightGBM [6] construit des arbres de décision de manière séquentielle, chaque arbre corrigeant les erreurs des précédents. Il peut représenter des relations non linéaires et des interactions. Ses hyperparamètres sont fixés à l'avance, et ses probabilités sont calibrées par régression isotonique.

**Performance.** Le modèle détecte 44 des 64 cas à risque, avec 16 fausses alertes.

**Interprétation.** Le F1 passe de 0,94 sur l'apprentissage à 0,71 sur le test. Cet écart suggère un surapprentissage, auquel peut s'ajouter le changement de période.

<details style="margin-bottom: 1rem;">
<summary style="cursor: pointer; color: var(--global-theme-color);">Voir la sortie Python</summary>
<pre style="font-size: 0.8rem; padding: 0.75rem; overflow-x: auto;">
              precision    recall  f1-score   support
  SOUTENABLE      0.667     0.714     0.690        56
    À RISQUE      0.733     0.688     0.710        64
    accuracy                          0.700       120

F1 Train: 0.9395
F1 Test:  0.7097

              feature  importance
Corruption_Governance         145
    External_Debt_GDP         121
 Debt_Service_Exports         114
     Net_ODA_received          99
        Exchange_Rate          87
           GDP_Growth          65
      Current_Account          45
</pre>
<img src="/assets/img/dette_lightgbm_seuil.png" alt="Scores de LightGBM selon le seuil de décision" style="max-width: 620px; width: 100%; border-radius: 6px; margin: 0.5rem 0;">
</details>

### 7. Random Forest et XGBoost

Random Forest [7] agrège les prédictions d'arbres construits sur des échantillons aléatoires, ce qui réduit la variance. XGBoost [8] repose, comme LightGBM, sur une construction séquentielle des arbres, avec une pénalisation de leur complexité.

**Performance.** Random Forest détecte 55 des 64 cas à risque, avec 16 fausses alertes. XGBoost en détecte 46, avec 15 fausses alertes.

**Interprétation.** Random Forest obtient le meilleur F1 (0,815) et la meilleure AUC calculée (0,817) sur le test. Il est donc retenu comme modèle principal.

<img src="/assets/img/dette_random_forest_xgboost.png" alt="Comparaison de Random Forest et XGBoost sur le test" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">

<small>Figure 2. Random Forest et XGBoost sur le test 2022-2024.</small>

<details style="margin-bottom: 1rem;">
<summary style="cursor: pointer; color: var(--global-theme-color);">Voir la sortie Python</summary>
<pre style="font-size: 0.8rem; padding: 0.75rem; overflow-x: auto;">
       Modèle  CV_Score  Test_F1  Test_AUC  Test_Recall  Test_Precision  CV_Test_Gap
Random Forest  0.964941 0.814815  0.816685     0.859375        0.774648     0.150126
      XGBoost  0.967770 0.736000  0.791574     0.718750        0.754098     0.231770

Random Forest : importance des variables
    External_Debt_GDP    0.219748
Corruption_Governance    0.196979
        Exchange_Rate    0.157292
 Debt_Service_Exports    0.135442
     Net_ODA_received    0.118809
           GDP_Growth    0.088195
      Current_Account    0.083535
</pre>
</details>

## Validation et choix du modèle

Les réglages sont choisis sur les données d'apprentissage (2008-2021), après rééquilibrage. Les années 2022 à 2024 sont réservées à la comparaison des modèles.

| Modèle | Méthode de validation | Critère |
|---|---|---|
| Régression polytomique | Validation croisée stratifiée, 5 blocs | Rappel moyen des quatre classes |
| Régression binomiale | Validation croisée stratifiée, 5 blocs | Score fondé sur le coût |
| LightGBM | 25 % de l'apprentissage mis de côté | Perte logarithmique (arrêt anticipé) |
| Random Forest et XGBoost | Validation croisée stratifiée, 5 blocs | F1 |

Le modèle final est celui qui obtient le F1 le plus élevé sur le test. Ce critère tient compte à la fois des cas à risque manqués et des fausses alertes.

## Résultats

### Performance des modèles

Les modèles à deux classes sont évalués sur les mêmes 120 observations. La première ligne sert de repère : elle correspond à une règle qui classerait toutes les observations « à risque ».

| Modèle | Exactitude | Précision | Rappel | F1 | AUC |
|---|---|---|---|---|---|
| *Règle de référence* | 0,533 | 0,533 | 1,000 | 0,696 | 0,500 |
| Régression logistique (seuil 0,25) | 0,567 | 0,552 | 1,000 | 0,711 | 0,660 |
| LightGBM | 0,700 | 0,733 | 0,688 | 0,710 | non calculée |
| XGBoost | 0,725 | 0,754 | 0,719 | 0,736 | 0,792 |
| **Random Forest** | **0,792** | **0,775** | 0,859 | **0,815** | **0,817** |

Random Forest obtient le meilleur F1 et la meilleure AUC calculée. Au seuil retenu, la régression logistique dépasse à peine la règle de référence.

### Écart entre validation et test

| Modèle | F1 en validation croisée | F1 sur le test |
|---|---|---|
| Random Forest | 0,965 | 0,815 |
| XGBoost | 0,968 | 0,736 |

Le F1 baisse nettement sur les années récentes, surtout pour XGBoost. Les conclusions s'appuient donc sur les scores du test.

### Importance des variables

Le tableau donne le rang de chaque variable dans les trois modèles (1 = la plus importante) :

| Variable | Régression binomiale | LightGBM | Random Forest |
|---|---|---|---|
| **Dette extérieure** | **1** | **2** | **1** |
| Transparence et lutte contre la corruption | 6 | 1 | 2 |
| Taux de change | 2 | 5 | 3 |
| Service de la dette | 7 | 3 | 4 |
| Aide publique au développement | 4 | 4 | 5 |
| Croissance du PIB | 3 | 6 | 6 |
| Solde courant | 5 | 7 | 7 |

<small>Rangs selon la valeur absolue des coefficients (régression), le nombre d'utilisations dans les arbres (LightGBM) et la réduction d'impureté (Random Forest).</small>

La dette extérieure est la seule variable classée parmi les deux premières dans les trois modèles. La gouvernance est importante dans les modèles à base d'arbres, mais pas dans la régression.

### Cas de détresse

Dans le modèle à quatre classes, 12 des 19 cas en détresse sont manqués : 6 sont classés en risque faible et 6 en risque modéré.

## Discussion

**Un apport réel, mais partiel.** Random Forest distingue mieux les pays à risque que la régression logistique. Il manque cependant 9 cas sur 64. Il peut donc aider à repérer les pays à examiner en priorité, sans remplacer l'analyse d'un économiste.

**Un arbitrage entre deux erreurs.** La régression logistique ne manque aucun cas à risque, mais elle produit 52 fausses alertes, contre 16 pour Random Forest. Le choix dépend donc du coût attribué à chaque erreur.

**La dette ne suffit pas à expliquer le classement.** Le poids de la gouvernance dans les modèles à base d'arbres peut indiquer des effets non linéaires ou des interactions. Ces résultats décrivent des associations, et non des liens de cause à effet.

## Limites et perspectives

### Limites

**Données**
- **Valeurs récentes estimées.** En 2024, 55 % des valeurs des variables explicatives sont imputées. De plus, l'imputation utilise toute la période, y compris les années du test.
- **Variables absentes.** Les données ne contiennent ni solde budgétaire, ni dette publique totale, ni inflation, ni taux d'intérêt.
- **Taux de change peu comparable.** Son niveau dépend de l'unité monétaire de chaque pays, et pas seulement de sa situation économique.

**Évaluation**
- **Test de petite taille.** Il compte 120 observations, soit 40 pays sur trois ans. Random Forest donne 8 bonnes réponses de plus que XGBoost : cet écart est à lire avec prudence.
- **Validation croisée trop optimiste.** Elle mélange les années et intervient après le rééquilibrage. Des observations très proches peuvent donc se trouver des deux côtés.
- **Choix faits sur le test.** Le modèle final et le seuil de la régression logistique sont choisis sur les données de test. Leurs scores peuvent être trop favorables.
- **Critère de choix discutable.** Selon la fonction de coût, la régression logistique serait préférée à Random Forest (52 contre 106). Le seuil de Random Forest n'a toutefois pas été optimisé selon ce coût.
- **Rééquilibrage plus fort que prévu.** La classe DISTRESS devait atteindre 108 observations. Elle en compte 198.

**Interprétation**
- **Part de circularité.** Le FMI utilise déjà des ratios de dette extérieure et la qualité des institutions pour établir son classement [9]. Le modèle peut donc retrouver en partie cette règle.

### Perspectives

- **Validation temporelle :** apprendre sur le passé et valider sur les années suivantes, avec un rééquilibrage limité à chaque apprentissage.
- **Analyse SHAP :** expliquer les prédictions pays par pays.
- **Tests de robustesse :** comparer les résultats par groupe de revenu et par région.
- **Référence plus exigeante :** comparer les modèles à une règle qui reprend le classement de l'année précédente.

## Conclusion

Ce travail cherchait à savoir dans quelle mesure les méthodes de machine learning peuvent être appliquées efficacement à l'analyse économique, à partir du cas de la soutenabilité de la dette extérieure.

Sur 40 pays, Random Forest distingue mieux les pays à risque que la régression logistique (AUC de 0,817 contre 0,660). La dette extérieure est la variable la plus importante dans l'ensemble des modèles, tandis que la gouvernance compte surtout dans les modèles à base d'arbres. Mais les scores baissent nettement sur les années récentes, et les cas de détresse restent difficiles à reconnaître.

Le machine learning est donc un outil utile pour l'analyse économique, à condition de le tester sur des années futures et de vérifier ce qu'il apprend.

## Outils

Python : `wbdata`, `pandas`, `scikit-learn`, `imbalanced-learn`, `scikit-optimize`, `xgboost`, `lightgbm`, `matplotlib`, `seaborn`.

## Références

1. FMI. [The Debt Sustainability Framework for Low-Income Countries](https://www.imf.org/external/pubs/ft/dsa/lic.htm).
2. Reinhart, C. M. et Rogoff, K. S. (2010). Growth in a Time of Debt. *American Economic Review*, 100(2), 573-578. [doi:10.1257/aer.100.2.573](https://doi.org/10.1257/aer.100.2.573).
3. Herndon, T., Ash, M. et Pollin, R. (2014). Does high public debt consistently stifle economic growth? A critique of Reinhart and Rogoff. *Cambridge Journal of Economics*, 38(2), 257-279. [doi:10.1093/cje/bet075](https://doi.org/10.1093/cje/bet075).
4. Banque mondiale. World Development Indicators. Exemple : [External debt stocks (% of GNI)](https://data.worldbank.org/indicator/DT.DOD.DECT.GN.ZS).
5. Batista, G., Prati, R. et Monard, M. (2004). A Study of the Behavior of Several Methods for Balancing Machine Learning Training Data. *ACM SIGKDD Explorations*, 6(1), 20-29. [doi:10.1145/1007730.1007735](https://doi.org/10.1145/1007730.1007735).
6. Ke, G. et al. (2017). LightGBM: A Highly Efficient Gradient Boosting Decision Tree. *Advances in Neural Information Processing Systems*, 30.
7. Breiman, L. (2001). Random Forests. *Machine Learning*, 45, 5-32. [doi:10.1023/A:1010933404324](https://doi.org/10.1023/A:1010933404324).
8. Chen, T. et Guestrin, C. (2016). XGBoost: A Scalable Tree Boosting System. *Proceedings of KDD 2016*, 785-794. [doi:10.1145/2939672.2939785](https://doi.org/10.1145/2939672.2939785).
9. FMI et Banque mondiale (2026). [Review of Bank-Fund Debt Sustainability Framework for Low Income Countries](https://www.imf.org/-/media/files/about/partners/cso/2026-lic-dsf-review-presentation-for-public-consultation.pdf). Présentation pour consultation publique.

[← Tous les projets](/projects/)
