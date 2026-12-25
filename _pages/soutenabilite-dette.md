---
layout: page
title: "Évaluer la soutenabilité de la dette extérieure avec le machine learning"
description: "Régression logistique, Random Forest, XGBoost et LightGBM comparés sur 40 pays (2008-2024) · Projet académique de groupe · INSEA · Python"
permalink: /projects/soutenabilite-dette/
nav: false
---

**Dans quelle mesure les méthodes de machine learning peuvent-elles être appliquées efficacement à l'analyse économique ?** Ce projet y répond à partir d'un cas concret : la soutenabilité de la dette extérieure.

<small>Projet de groupe (quatre étudiants), décembre 2025. Ma partie : l'équilibrage des données et la régression logistique polytomique. [Code sur GitHub](https://github.com/AmineElghaouti/Projet_ML_Finance).</small>

## Introduction

L'endettement extérieur permet aux pays à faible revenu de financer leur développement, mais il les fragilise lorsque son remboursement devient difficile. Repérer tôt les pays à risque est donc un enjeu important pour les gouvernements comme pour les créanciers.

Pour évaluer ce risque, le FMI et la Banque mondiale utilisent un cadre commun, qui compare la dette de chaque pays à des seuils adaptés à sa capacité d'endettement et tient compte du jugement des experts [1]. Des travaux connus ont aussi cherché des seuils de dette au-delà desquels la croissance ralentit [2], mais leurs résultats ont été contestés [3]. Ces débats invitent à examiner des méthodes capables de prendre en compte plusieurs variables à la fois et leurs interactions.

Ce projet étudie l'apport du machine learning à cette question. Dans quelle mesure reconnaît-il mieux qu'une régression logistique les pays dont la dette extérieure est jugée à risque par le FMI, et quelles variables contribuent le plus à ce classement ?

Pour y répondre, nous réunissons sept indicateurs de la Banque mondiale et les évaluations du FMI pour 40 pays, de 2008 à 2024. Nous comparons une régression logistique à trois méthodes : Random Forest, XGBoost et LightGBM. L'objectif n'est pas de construire un modèle parfait, mais d'évaluer l'utilité de ces méthodes pour l'analyse économique.

Nous présentons d'abord les données et la méthode, puis les résultats, avant de discuter les limites de l'étude.

## Contexte

La soutenabilité de la dette est une question centrale pour la stabilité macroéconomique et la politique budgétaire. Les approches fondées sur des seuils peuvent mal saisir certaines interactions entre variables économiques, surtout en période de tension financière.

Pour les pays à faible revenu, le FMI et la Banque mondiale classent le risque de surendettement en quatre catégories : faible, modéré, élevé et en détresse [1]. C'est ce classement que nous cherchons à retrouver. Les risques faible et modéré forment la classe « soutenable », les risques élevé et en détresse la classe « à risque ».

## Problématique

> **Dans quelle mesure le machine learning reconnaît-il mieux qu'une régression logistique les pays dont la dette extérieure est jugée à risque par le FMI, et quelles variables contribuent le plus à ce classement ?**

## Données

Les données couvrent 40 pays de 2008 à 2024, soit 680 observations (40 pays × 17 années). Le classement du risque est disponible pour 672 d'entre elles.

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

La variable à prédire est le classement du risque. Les classes sont déséquilibrées :

| Classe | Observations | Part |
|---|---|---|
| Risque faible (LOW) | 140 | 20,8 % |
| Risque modéré (MODERATE) | 261 | 38,8 % |
| Risque élevé (HIGH) | 202 | 30,1 % |
| En détresse (DISTRESS) | 69 | 10,3 % |

## Démarche

### Étape 1. Traiter les valeurs manquantes

*Pourquoi ?* Il manque 280 valeurs, dont 154 pour la seule année 2024. Nous avons préparé deux options.

- *Option 1 :* supprimer les lignes incomplètes. Il reste 545 observations sur 672.
- *Option 2 :* interpoler dans le temps pour chaque pays, puis compléter par la médiane du pays et, en dernier recours, par la médiane de l'échantillon. Les 672 observations sont gardées.
- *Décision :* l'option 2 est retenue pour estimer les modèles.

### Étape 2. Séparer le passé et le futur

*Pourquoi ?* Un modèle utile doit prédire des années qu'il n'a pas vues.

- *Apprentissage :* 2008 à 2021, soit 552 observations.
- *Test :* 2022 à 2024, soit 120 observations.
- Les variables sont standardisées avec la moyenne et l'écart-type de l'apprentissage.

### Étape 3. Équilibrer les classes

*Pourquoi ?* Avec seulement 50 cas en détresse dans l'apprentissage, un modèle peut les ignorer. Nous utilisons SMOTEENN [5], qui crée des observations artificielles, puis retire celles qui sont mal entourées. Le test n'est pas modifié.

- *Résultat :* l'apprentissage passe de 552 à 537 observations. La classe DISTRESS passe de 50 à 198, la classe MODERATE de 217 à 66.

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

### Étape 4. Régression logistique polytomique (quatre classes)

$$P(y_{it} = k) = \frac{\exp(\alpha_k + x_{it}^{\top}\beta_k)}{\sum_{j=1}^{4} \exp(\alpha_j + x_{it}^{\top}\beta_j)}$$

*Pourquoi ?* C'est le point de départ : un modèle simple, qui garde les quatre niveaux de risque du FMI.

- *Résultat :* 45 % de bonnes réponses sur le test, avec un rappel moyen de 0,48. Seuls 7 cas en détresse sur 19 sont reconnus.
- *Décision :* les modèles suivants regroupent les classes en deux groupes : « à risque » (HIGH et DISTRESS) et « soutenable » (LOW et MODERATE).

<img src="/assets/img/dette_polytomique_confusion.png" alt="Matrice de confusion de la régression logistique polytomique sur le test" style="max-width: 560px; width: 100%; border-radius: 6px; margin: 0.5rem 0;">

<small>Matrice de confusion de la régression polytomique, test 2022-2024.</small>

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

### Étape 5. Régression logistique binomiale (deux classes)

$$P(y_{it} = 1) = \frac{1}{1 + \exp\left(-(\alpha + x_{it}^{\top}\beta)\right)}$$

*Pourquoi ?* C'est la référence pour juger les modèles de machine learning. Ne pas voir un pays à risque est considéré comme dix fois plus grave qu'une fausse alerte :

$$\text{Coût} = 10 \times FN + 1 \times FP$$

où *FN* est le nombre de pays à risque non détectés et *FP* le nombre de fausses alertes.

- *Résultat :* le coût est le plus bas au seuil de 0,25. Le modèle détecte alors les 64 cas à risque, mais il donne aussi 52 fausses alertes sur 56 cas soutenables.
- *Décision :* ce modèle ne sépare presque pas les deux groupes à ce seuil. Il sert de point de comparaison.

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

### Étape 6. LightGBM

*Pourquoi ?* LightGBM [6] construit des arbres de décision les uns après les autres, chacun corrigeant les erreurs des précédents. Il peut saisir des relations non linéaires.

- *Résultat :* 44 cas à risque détectés sur 64, avec 16 fausses alertes. Le score F1 passe de 0,94 sur l'apprentissage à 0,71 sur le test.
- *Décision :* le modèle apprend trop les données d'apprentissage (surapprentissage).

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

### Étape 7. Random Forest et XGBoost

*Pourquoi ?* Random Forest [7] fait voter un grand nombre d'arbres indépendants. XGBoost [8] construit les arbres l'un après l'autre, comme LightGBM. Leurs réglages sont choisis par recherche bayésienne.

- *Résultat :* Random Forest détecte 55 cas à risque sur 64, avec 16 fausses alertes. XGBoost en détecte 46, avec 15 fausses alertes.
- *Décision :* Random Forest est retenu, avec le meilleur F1 sur le test (0,815).

<img src="/assets/img/dette_random_forest_xgboost.png" alt="Comparaison de Random Forest et XGBoost sur le test" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">

<small>Random Forest et XGBoost sur le test 2022-2024.</small>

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

## Résultats

**1. Random Forest donne les meilleurs résultats.** Tous les modèles à deux classes sont évalués sur les mêmes 120 observations (2022-2024) :

| Modèle | Exactitude | Précision | Rappel | F1 | AUC |
|---|---|---|---|---|---|
| *Toujours dire « à risque »* | 0,533 | 0,533 | 1,000 | 0,696 | 0,500 |
| Régression logistique (seuil 0,25) | 0,567 | 0,552 | 1,000 | 0,711 | 0,660 |
| LightGBM | 0,700 | 0,733 | 0,688 | 0,710 | non calculée |
| XGBoost | 0,725 | 0,754 | 0,719 | 0,736 | 0,792 |
| **Random Forest** | **0,792** | **0,775** | **0,859** | **0,815** | **0,817** |

La première ligne n'est pas un modèle. Elle donne le score d'une règle qui classerait tous les pays « à risque ».

**2. La régression logistique fait à peine mieux que cette règle.** Son F1 est de 0,711, contre 0,696. Son AUC, qui ne dépend pas du seuil choisi, est de 0,660, contre 0,817 pour Random Forest.

**3. La dette extérieure et la gouvernance comptent le plus.** La dette extérieure est la première variable de la régression binomiale et de Random Forest, et la deuxième de LightGBM. La note de transparence et de lutte contre la corruption est la première variable de LightGBM et la deuxième de Random Forest.

**4. Les cas de détresse restent difficiles à reconnaître.** Dans le modèle à quatre classes, 12 cas sur 19 sont manqués : 6 sont classés en risque faible et 6 en risque modéré.

**5. Les scores baissent sur les années récentes.** En validation croisée, Random Forest et XGBoost dépassent 0,96. Sur le test, ils tombent à 0,815 et 0,736.

## Ce que disent les résultats

**Le machine learning est utile ici, mais il ne règle pas tout.** Random Forest sépare mieux les pays que la régression logistique. Il manque pourtant 9 cas à risque sur 64. Il peut donc aider à repérer des pays à examiner, sans remplacer l'analyse d'un économiste.

**Le choix du modèle dépend de l'erreur que l'on accepte.** La régression logistique ne manque aucun pays à risque, mais elle alerte presque toujours. Random Forest en manque quelques-uns, avec beaucoup moins de fausses alertes.

**Un bon score en validation ne suffit pas.** Un score de 0,96 peut donner trop confiance. Le test sur des années futures montre une performance plus basse et plus réaliste.

**Le niveau de la dette n'explique pas tout.** La qualité des institutions compte aussi dans les modèles. Ce sont des associations, et non des liens de cause à effet.

## Limites et perspectives

### Limites

- **Un petit test.** Il contient 120 observations, soit 40 pays sur trois ans. Random Forest donne 8 bonnes réponses de plus que XGBoost : l'écart est à lire avec prudence.
- **Une validation croisée trop optimiste.** Elle est faite après l'équilibrage et sans tenir compte du temps. Des observations très proches peuvent se trouver des deux côtés.
- **Des seuils choisis sur le test.** Le seuil de 0,25 de la régression logistique est choisi sur les données de test. Son score est donc un peu trop favorable.
- **Des données récentes incomplètes.** Plus de la moitié des valeurs manquantes concernent 2024, une année du test. L'imputation utilise aussi toute la période.
- **Un équilibrage plus fort que prévu.** L'objectif était d'amener la classe DISTRESS à 108 observations. Avec les réglages utilisés, elle en compte 198.
- **Un taux de change peu comparable.** Son niveau dépend de la monnaie de chaque pays, et pas seulement de sa situation économique.
- **Une part de circularité.** Le FMI utilise déjà des ratios de dette extérieure et la qualité des institutions pour établir son classement [9]. Le modèle retrouve donc en partie la règle du FMI.
- **Des variables absentes.** Les données ne contiennent ni solde budgétaire, ni dette publique totale, ni inflation, ni taux d'intérêt. Le taux de change est la seule variable monétaire.

### Perspectives

- **Une validation croisée temporelle**, prévue au début du projet.
- **Une analyse SHAP**, pour expliquer les prédictions pays par pays.
- **Des tests de robustesse** par groupe de revenu et par région.
- **Une comparaison avec une règle simple** : reprendre le classement de l'année précédente.

## Conclusion

Ce travail cherchait à savoir dans quelle mesure les méthodes de machine learning peuvent être appliquées efficacement à l'analyse économique, à partir du cas de la soutenabilité de la dette extérieure.

Sur 40 pays, Random Forest distingue mieux les pays à risque que la régression logistique (AUC de 0,817 contre 0,660). La dette extérieure et la gouvernance sont les variables qui comptent le plus. Mais les scores baissent nettement sur les années récentes, et les cas de détresse restent difficiles à reconnaître.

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
