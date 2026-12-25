## Démarche économétrique

La démarche est ascendante : je pars du modèle le plus simple et je ne le complique que si un test le justifie. Données : 12 régions, 2015-2023, soit 108 observations.

### Étape 1. Modèle groupé (MCO)

ln(PIB_it) = α + β1 ln(POP_it) + β2 CHOM_it + ε_it

*Pourquoi ?* C'est le point de départ. Il suppose que toutes les régions ont le même niveau de base. Le PIB est très inégal entre régions : le logarithme réduit ces écarts et permet de lire β1 comme une élasticité.

![Distribution du PIB régional en 2022](images/etape1_distribution_PIB_2022.png)
![Distribution du logarithme du PIB en 2022](images/etape1_distribution_logPIB_2022.png)
![Sortie R : modèle groupé](images/etape1_modele_groupe.png)

### Étape 2. Les régions ont-elles des caractéristiques propres ?

ln(PIB_it) = β1 ln(POP_it) + β2 CHOM_it + μ_i + ε_it

- Test de Fisher, H0 : pas d'effets régionaux. F = 150,5 ; p < 0,001.
- *Décision :* H0 est rejetée, le modèle groupé est abandonné.

![Sortie R : effets fixes](images/etape2_effets_fixes.png)
![Sortie R : test de Fisher sur les régions](images/etape2_test_fisher_regions.png)

### Étape 3. Effets fixes ou aléatoires ?

- Test de Hausman, H0 : les effets régionaux ne sont pas corrélés aux variables explicatives. χ² = 22,4 ; p < 0,001.
- *Décision :* H0 est rejetée, les effets fixes sont retenus.

![Sortie R : test de Hausman](images/etape3_test_hausman.png)

### Étape 4. Les régions voisines se ressemblent-elles ?

- La matrice W relie chaque région à ses trois plus proches voisines, avec des lignes normalisées à 1.
- Test de Moran sur ln(PIB) en 2022, H0 : pas d'autocorrélation spatiale. I = 0,381 ; p = 0,013.
- *Décision :* H0 est rejetée, il faut tester l'ajout de l'espace dans le modèle.

![Carte du PIB régional en 2022](images/etape4_carte_PIB_2022.png)
![Carte des trois plus proches voisines](images/etape4_carte_voisinage_W.png)
![Sortie R : test de Moran](images/etape4_test_moran.png)

### Étape 5. Quelle forme de dépendance spatiale ?

| Test (effets fixes régionaux) | H0 | Statistique | p |
|---|---|---|---|
| LM lag (RSlag) | ρ = 0 | 44,41 | < 0,001 |
| LM erreur (RSerr) | λ = 0 | 12,03 | < 0,001 |
| LM lag robuste (adjRSlag) | ρ = 0 | 47,24 | < 0,001 |
| LM erreur robuste (adjRSerr) | λ = 0 | 14,85 | < 0,001 |

*Décision :* les deux formes sont significatives. La statistique robuste la plus élevée désigne d'abord le SAR (47,24 > 14,85). Comme les deux tests robustes rejettent H0, le SARAR, qui combine les deux formes, est aussi estimé.

![Sortie R : tests LM](images/etape5_tests_LM.png)

### Étape 6. Estimation des modèles spatiaux

- SAR : ln(PIB) = ρ W ln(PIB) + Xβ + μ + ε
- SEM : ln(PIB) = Xβ + μ + u, avec u = λ W u + ε
- SARAR : combine ρ et λ

| Modèle | Paramètre spatial | AIC |
|---|---|---|
| Effets fixes sans espace | aucun | -221,7 |
| SEM | λ = 0,79 (p < 0,001) | -253,0 |
| SAR | ρ = 0,67 (p < 0,001) | -275,8 |
| SARAR | ρ = 0,80 et λ = -0,73 | -288,6 |

*Décision :* les trois modèles spatiaux font mieux que le modèle sans espace, et le SARAR a le meilleur AIC. Mais son λ devient négatif, alors qu'il est positif dans le SEM : ce résultat est fragile. Avant de conclure, il faut vérifier que ces effets ne viennent pas d'une évolution commune à toutes les régions.

![Sortie R : SEM](images/etape6_SEM.png)
![Sortie R : SAR](images/etape6_SAR.png)
![Sortie R : SARAR](images/etape6_SARAR.png)
![Sortie R : comparaison des AIC](images/etape6_comparaison_AIC.png)

### Étape 7. Voisinage ou évolution commune ?

*Pourquoi ?* L'inflation ou la crise du Covid-19 touchent toutes les régions à la fois et peuvent imiter un effet de voisinage. Des effets annuels δ_t sont donc ajoutés.

- Test de Fisher, H0 : pas d'effets annuels. F = 11,9 ; p < 0,001. Ils sont nécessaires.

| Modèle avec effets régionaux et annuels | Paramètre spatial | Test LR contre le modèle sans espace | AIC |
|---|---|---|---|
| Sans espace | aucun | | -286,1 |
| SEM | λ = 0,15 | p = 0,42 | -284,7 |
| SAR | ρ = 0,23 | p = 0,10 | -286,7 |
| SARAR | ρ = 0,46 et λ = -0,42 | p = 0,11 | -286,4 |

*Décision :* aucun des trois modèles spatiaux n'améliore significativement le modèle sans espace, et les AIC sont presque égaux. Le modèle le plus simple est retenu.

![Sortie R : test de Fisher sur les années](images/etape7_test_fisher_annees.png)
![Sortie R : modèles spatiaux avec effets annuels](images/etape7_modeles_spatiaux_effets_annuels.png)
![Sortie R : tests LR](images/etape7_tests_LR.png)
![Sortie R : comparaison des AIC](images/etape7_comparaison_AIC.png)

### Étape 8. Modèle final

ln(PIB_it) = 0,69 ln(POP_it) + 0,005 CHOM_it + μ_i + δ_t + ε_it

- Population : p = 0,008. Une population supérieure de 1 % est associée à un PIB supérieur d'environ 0,69 %.
- Chômage : p = 0,23, non significatif.

![Sortie R : modèle final](images/etape8_modele_final.png)

### Limite

Les modèles de Durbin (SDM, SDEM), qui ajoutent les variables des voisines, ont un meilleur AIC (-321,4 et -325,2). Ils ne sont pas retenus : l'effet estimé de la population voisine (environ 4) est irréaliste et dépend surtout d'une seule région, Laâyoune-Sakia El Hamra. L'effet du voisinage n'est donc pas démontré, mais il n'est pas exclu. Avec 12 régions, ces résultats restent à interpréter avec prudence.

![Sortie R : modèles de Durbin](images/limite_modeles_durbin.png)
