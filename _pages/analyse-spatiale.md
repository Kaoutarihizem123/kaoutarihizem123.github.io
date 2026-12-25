---
layout: page
title: "Analyse économétrique spatiale de panel : déterminants du PIB régional au Maroc"
description: "Population, chômage et PIB régional au Maroc : une analyse en économétrie spatiale sur données de panel (2015-2023) · Projet académique · INSEA · R"
permalink: /projects/analyse-spatiale/
nav: false
---

**Le PIB d'une région dépend-il seulement de ses propres caractéristiques, ou aussi de la situation de ses voisines ?** Ce projet cherche à le mesurer pour les 12 régions du Maroc.

## Introduction

Les régions du Maroc ne se développent pas toutes au même niveau : quelques-unes concentrent une grande partie de la richesse, tandis que d'autres restent en retrait. Mais une région n'est jamais isolée. Elle échange avec ses voisines et peut profiter de leur dynamisme ou subir les mêmes difficultés.

Ce projet étudie le PIB des douze régions du Maroc de 2015 à 2023, en fonction de leur population, de leur chômage et de leur voisinage. Il s'appuie sur l'économétrie spatiale, en partant d'un modèle simple, puis en testant à chaque étape s'il faut le compléter.

La page présente d'abord le contexte et la problématique, puis les données et la démarche. Elle se termine par les résultats, leur interprétation, les limites et une conclusion.

## Contexte

« Il n'y a de place, ni aujourd'hui, ni demain, pour un Maroc avançant à deux vitesses » : le discours du Trône du 29 juillet 2025 place les écarts entre territoires au centre du débat public [1]. Les chiffres montrent l'ampleur du sujet. En 2023, trois régions sur douze, Casablanca-Settat, Rabat-Salé-Kénitra et Tanger-Tétouan-Al Hoceïma, produisent 58,5 % du PIB national [2]. Le PIB par habitant va de 25 324 DH dans la région de Drâa-Tafilalet à 89 533 DH à Dakhla-Oued Ed-Dahab, et l'écart moyen entre régions s'est encore creusé, de 13 886 DH en 2022 à 15 064 DH en 2023 [2].

Cette concentration ne concerne pas que la production. Entre 2014 et 2022, Casablanca-Settat a reçu 21 % des investissements étrangers en nouveaux projets, contre 1 % pour l'Oriental [3]. En 2024, le chômage atteint 20,9 % dans l'Oriental et 22,2 % dans les régions du Sud, contre 8,9 % à Marrakech-Safi [4].

Réduire ces écarts est un objectif inscrit dans les textes. La Constitution de 2011 fonde l'organisation du Royaume sur une « régionalisation avancée » et crée un fonds de solidarité interrégionale [5]. Le Nouveau modèle de développement appelle à un « Maroc des Régions » prospère et dynamique [6]. En octobre 2025, le Conseil des ministres a inscrit une nouvelle génération de programmes de développement territorial intégré parmi les priorités du budget 2026 [7].

La théorie économique aide à comprendre pourquoi ces écarts durent. Selon Krugman (1991), les entreprises s'installent là où se trouve déjà la demande, ce qui attire à son tour de nouvelles entreprises [8]. La première loi de la géographie de Tobler (1970) ajoute que les choses proches sont plus liées entre elles que les choses éloignées [9]. Le PIB d'une région pourrait donc dépendre aussi de celui de ses voisines.

Les travaux sur le Maroc vont dans ce sens : les régions voisines ont tendance à se ressembler, que l'on mesure le PIB [10], le PIB par habitant [11, 12] ou le chômage [11]. En revanche, l'effet d'une région sur ses voisines reste discuté : son signe change d'un modèle à l'autre [11], et il n'est pas toujours significatif [10, 12]. Le rattrapage n'est pas acquis non plus : les régions les moins riches n'ont pas grandi plus vite que les autres entre 2014 et 2020 [11], et une étude de 2025 situe le Maroc dans une phase où les écarts augmentent avec la croissance [13].

## Problématique

C'est dans ce débat que s'inscrit ce projet. Une régression classique traite chaque région comme si elle était isolée, ce qui peut fausser les estimations lorsque les régions sont liées. L'économétrie spatiale intègre ces liens de voisinage. En comparant plusieurs modèles, dont le SAR, le SEM et le SARAR, sur les douze régions de 2015 à 2023, ce travail pose la question suivante :

> **Dans quelle mesure le PIB d'une région marocaine dépend-il de ses régions voisines, et quel rôle jouent la population et le chômage dans les écarts entre régions ?**

## Données

Cette étude mobilise des données régionales annuelles produites par le Haut-Commissariat au Plan (HCP). Elles couvrent les douze régions du Maroc sur la période 2015-2023, soit un panel cylindré de 108 observations (12 régions × 9 années). Le Maroc comptait seize régions avant le découpage de 2015, qui en a fixé le nombre à douze ; la période 2015-2023 a donc été retenue afin d'éviter une rupture territoriale et de garantir la comparabilité des données.

La variable dépendante est le produit intérieur brut (PIB) régional, base 2014, exprimé en millions de dirhams. Les variables explicatives sont la population régionale, en nombre d'habitants, et le taux de chômage, en pourcentage, issu de l'Enquête nationale sur l'emploi. Dans les modèles de panel, le PIB et la population sont exprimés en logarithme.


Ce travail adapte au cas marocain une démarche d'économétrie spatiale existante, inspirée de [Tonge (2016)](https://rpubs.com/christiantonge/270405) et, pour les modèles de panel, des scripts R d'[M.Ilyes Boumahdi](https://sites.google.com/site/ilyesboumahdi).

L'étude se limite volontairement à deux variables explicatives, disponibles chaque année auprès du HCP pour les douze régions sur la période 2015-2023. D'autres déterminants importants, comme l'investissement public, le capital humain, l'éducation ou l'infrastructure, ne sont pas pris en compte, ce qui peut biaiser les coefficients estimés. Les effets fixes régionaux captent les caractéristiques stables de chaque région, mais les coefficients estimés doivent être interprétés comme des associations et non comme des effets causaux.

Une analyse en coupe transversale est également menée pour l'année 2022. Les limites géographiques des régions proviennent d'un fichier cartographique (shapefile), à partir duquel sont construites deux matrices de pondération spatiale.

Pour le panel, chaque région est reliée à ses trois plus proches voisines (k = 3). Ce choix attribue à chaque région le même nombre de voisines, sans relier des régions trop éloignées. Il est cohérent avec les travaux d'[Ouhakki, El Kadib et Rais (2022)](https://hal.science/hal-03911488v1), qui ont comparé quatre matrices sur les douze régions du Maroc (Queen, un voisin, trois voisins et distance) et retenu celle à trois voisins, associée aux valeurs d'AIC les plus faibles, donc au meilleur ajustement.

Pour la coupe transversale de 2022, deux régions sont considérées comme voisines lorsqu'elles partagent une frontière ou un point de contact (contiguïté de type Queen).

<img src="/assets/img/spatial-donnees-r.png" alt="Aperçu des données et statistiques descriptives dans R" style="max-width: 100%; border-radius: 6px;">

<small>Aperçu des données et statistiques descriptives sous R : 108 observations, 5 variables.</small>

## Démarche économétrique

La démarche est ascendante : je pars du modèle le plus simple et je ne le complique que si un test le justifie. Données : 12 régions, 2015-2023, soit 108 observations.

### Étape 1. Modèle groupé (MCO)

$$\ln(PIB_{it}) = \alpha + \beta_1 \ln(POP_{it}) + \beta_2\, CHOM_{it} + \varepsilon_{it}$$

*Pourquoi ?* C'est le point de départ. Il suppose que toutes les régions ont le même niveau de base. Le PIB est très inégal entre régions : le logarithme réduit ces écarts et permet de lire β1 comme une élasticité.

<img src="/assets/img/etape1_distribution_PIB_2022.png" alt="Distribution du PIB régional en 2022" style="max-width: 620px; width: 100%; border-radius: 6px; margin: 0.5rem 0;">

<small>Distribution du PIB régional en 2022.</small>

<img src="/assets/img/etape1_distribution_logPIB_2022.png" alt="Distribution du logarithme du PIB en 2022" style="max-width: 620px; width: 100%; border-radius: 6px; margin: 0.5rem 0;">

<small>Distribution du logarithme du PIB en 2022.</small>

<details style="margin-bottom: 1rem;">
<summary style="cursor: pointer; color: var(--global-theme-color);">Voir la sortie R</summary>

<img src="/assets/img/etape1_modele_groupe.png" alt="Sortie R : modèle groupé" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">

</details>


### Étape 2. Les régions ont-elles des caractéristiques propres ?

$$\ln(PIB_{it}) = \beta_1 \ln(POP_{it}) + \beta_2\, CHOM_{it} + \mu_i + \varepsilon_{it}$$

- Test de Fisher, H0 : pas d'effets régionaux. F = 150,5 ; p < 0,001.
- *Décision :* H0 est rejetée, le modèle groupé est abandonné.

<details style="margin-bottom: 1rem;">
<summary style="cursor: pointer; color: var(--global-theme-color);">Voir la sortie R</summary>

<img src="/assets/img/etape2_effets_fixes.png" alt="Sortie R : effets fixes" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">

<img src="/assets/img/etape2_test_fisher_regions.png" alt="Sortie R : test de Fisher sur les régions" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">

</details>


### Étape 3. Effets fixes ou aléatoires ?

- Test de Hausman, H0 : les effets régionaux ne sont pas corrélés aux variables explicatives. χ² = 22,4 ; p < 0,001.
- *Décision :* H0 est rejetée, les effets fixes sont retenus.

<details style="margin-bottom: 1rem;">
<summary style="cursor: pointer; color: var(--global-theme-color);">Voir la sortie R</summary>

<img src="/assets/img/etape3_test_hausman.png" alt="Sortie R : test de Hausman" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">

</details>


### Étape 4. Les régions voisines se ressemblent-elles ?

- La matrice W relie chaque région à ses trois plus proches voisines, avec des lignes normalisées à 1.
- Test de Moran sur ln(PIB) en 2022, H0 : pas d'autocorrélation spatiale. I = 0,381 ; p = 0,013.
- *Décision :* H0 est rejetée, il faut tester l'ajout de l'espace dans le modèle.

<img src="/assets/img/etape4_carte_PIB_2022.png" alt="Carte du PIB régional en 2022" style="max-width: 620px; width: 100%; border-radius: 6px; margin: 0.5rem 0;">

<small>Carte du PIB régional en 2022.</small>

<img src="/assets/img/etape4_carte_voisinage_W.png" alt="Carte des trois plus proches voisines" style="max-width: 620px; width: 100%; border-radius: 6px; margin: 0.5rem 0;">

<small>Carte des trois plus proches voisines.</small>

<details style="margin-bottom: 1rem;">
<summary style="cursor: pointer; color: var(--global-theme-color);">Voir la sortie R</summary>

<img src="/assets/img/etape4_test_moran.png" alt="Sortie R : test de Moran" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">

</details>


### Étape 5. Quelle forme de dépendance spatiale ?

| Test (effets fixes régionaux) | H0 | Statistique | p |
|---|---|---|---|
| LM lag (RSlag) | ρ = 0 | 44,41 | < 0,001 |
| LM erreur (RSerr) | λ = 0 | 12,03 | < 0,001 |
| LM lag robuste (adjRSlag) | ρ = 0 | 47,24 | < 0,001 |
| LM erreur robuste (adjRSerr) | λ = 0 | 14,85 | < 0,001 |

*Décision :* les deux formes sont significatives. La statistique robuste la plus élevée désigne d'abord le SAR (47,24 > 14,85). Comme les deux tests robustes rejettent H0, le SARAR, qui combine les deux formes, est aussi estimé.

<details style="margin-bottom: 1rem;">
<summary style="cursor: pointer; color: var(--global-theme-color);">Voir la sortie R</summary>

<img src="/assets/img/etape5_tests_LM.png" alt="Sortie R : tests LM" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">

</details>


### Étape 6. Estimation des modèles spatiaux

- SAR : $$\ln(PIB) = \rho W \ln(PIB) + X\beta + \mu + \varepsilon$$
- SEM : $$\ln(PIB) = X\beta + \mu + u$$, avec $$u = \lambda W u + \varepsilon$$
- SARAR : combine $$\rho$$ et $$\lambda$$

| Modèle | Paramètre spatial | AIC |
|---|---|---|
| Effets fixes sans espace | aucun | -221,7 |
| SEM | λ = 0,79 (p < 0,001) | -253,0 |
| SAR | ρ = 0,67 (p < 0,001) | -275,8 |
| SARAR | ρ = 0,80 et λ = -0,73 | -288,6 |

*Décision :* les trois modèles spatiaux font mieux que le modèle sans espace, et le SARAR a le meilleur AIC. Mais son λ devient négatif, alors qu'il est positif dans le SEM : ce résultat est fragile. Avant de conclure, il faut vérifier que ces effets ne viennent pas d'une évolution commune à toutes les régions.

<details style="margin-bottom: 1rem;">
<summary style="cursor: pointer; color: var(--global-theme-color);">Voir la sortie R</summary>

<img src="/assets/img/etape6_SEM.png" alt="Sortie R : SEM" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">

<img src="/assets/img/etape6_SAR.png" alt="Sortie R : SAR" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">

<img src="/assets/img/etape6_SARAR.png" alt="Sortie R : SARAR" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">

<img src="/assets/img/etape6_comparaison_AIC.png" alt="Sortie R : comparaison des AIC" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">

</details>


### Étape 7. Voisinage ou évolution commune ?

*Pourquoi ?* L'inflation ou la crise du Covid-19 touchent toutes les régions à la fois et peuvent imiter un effet de voisinage. Des effets annuels $$\delta_t$$ sont donc ajoutés.

- Test de Fisher, H0 : pas d'effets annuels. F = 11,9 ; p < 0,001. Ils sont nécessaires.

| Modèle avec effets régionaux et annuels | Paramètre spatial | Test LR contre le modèle sans espace | AIC |
|---|---|---|---|
| Sans espace | aucun | | -286,1 |
| SEM | λ = 0,15 | p = 0,42 | -284,7 |
| SAR | ρ = 0,23 | p = 0,10 | -286,7 |
| SARAR | ρ = 0,46 et λ = -0,42 | p = 0,11 | -286,4 |

*Décision :* aucun des trois modèles spatiaux n'améliore significativement le modèle sans espace, et les AIC sont presque égaux. Le modèle le plus simple est retenu.

<details style="margin-bottom: 1rem;">
<summary style="cursor: pointer; color: var(--global-theme-color);">Voir la sortie R</summary>

<img src="/assets/img/etape7_test_fisher_annees.png" alt="Sortie R : test de Fisher sur les années" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">

<img src="/assets/img/etape7_modeles_spatiaux_effets_annuels.png" alt="Sortie R : modèles spatiaux avec effets annuels" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">

<img src="/assets/img/etape7_tests_LR.png" alt="Sortie R : tests LR" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">

<img src="/assets/img/etape7_comparaison_AIC.png" alt="Sortie R : comparaison des AIC" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">

</details>


### Étape 8. Modèle final

$$\ln(PIB_{it}) = 0{,}69 \ln(POP_{it}) + 0{,}005\, CHOM_{it} + \mu_i + \delta_t + \varepsilon_{it}$$

- Population : p = 0,008. Une population supérieure de 1 % est associée à un PIB supérieur d'environ 0,69 %.
- Chômage : p = 0,23, non significatif.

<details style="margin-bottom: 1rem;">
<summary style="cursor: pointer; color: var(--global-theme-color);">Voir la sortie R</summary>

<img src="/assets/img/etape8_modele_final.png" alt="Sortie R : modèle final" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">

</details>


### Remarque : les modèles de Durbin

Les modèles de Durbin (SDM, SDEM), qui ajoutent les variables des voisines, ont un meilleur AIC (-321,4 et -325,2). Ils ne sont pas retenus : l'effet estimé de la population voisine (environ 4) est irréaliste et dépend surtout d'une seule région, Laâyoune-Sakia El Hamra. L'effet du voisinage n'est donc pas démontré, mais il n'est pas exclu. Avec 12 régions, ces résultats restent à interpréter avec prudence.

<details style="margin-bottom: 1rem;">
<summary style="cursor: pointer; color: var(--global-theme-color);">Voir la sortie R</summary>

<img src="/assets/img/limite_modeles_durbin.png" alt="Sortie R : modèles de Durbin" style="max-width: 100%; border-radius: 6px; margin: 0.5rem 0;">

</details>
## Résultats

**1. Les régions voisines se ressemblent.** En 2022, l'indice de Moran du PIB (en logarithme) est positif et significatif (I = 0,508 ; p = 0,005 ; contiguïté Queen). Pour 2019, avec trois voisins, il vaut 0,398, une valeur très proche de celle d'Ouhakki, El Kadib et Rais (2022), soit 0,394.

**2. La population est le principal facteur associé au PIB régional.** En 2022, la population et le chômage expliquent 92 % des différences de PIB entre régions. Dans le panel SAR avec effets régionaux et annuels, le coefficient de la population est de 0,55 (p = 0,03). Ce signe positif rejoint Rouahi et Abdenour (2025), qui utilisent la densité et la population active.

**3. Le chômage n'a pas d'effet significatif dans les modèles spatiaux.** Dans le SAR à effets fixes régionaux, son coefficient est de 0,004 (p = 0,21). Rouahi et Abdenour (2025) ne trouvent pas non plus d'effet direct significatif du chômage sur la croissance dans leur modèle retenu.

**4. Les écarts ne se referment pas.** Entre 2015 et 2023, les régions les moins riches par habitant n'ont pas eu une croissance significativement plus rapide (β = 0,012 ; p = 0,23). Rouahi et Abdenour (2025) concluent aussi à l'absence de convergence absolue sur 2014-2020.

**5. L'effet direct du voisinage n'est pas démontré.** Il paraît fort au départ, mais s'affaiblit nettement une fois la tendance nationale retirée :

| Paramètre spatial | Effets régionaux | Effets régionaux et annuels |
|---|---|---|
| SAR (ρ) | 0,67 (p < 0,001) | 0,23 (p = 0,10) |
| SEM (λ) | 0,79 (p < 0,001) | 0,15 (p = 0,42) |

La dépendance observée vient donc surtout d'une évolution commune à toutes les régions. Le SARAR n'est pas interprété : son λ est négatif, alors qu'il est positif dans le SEM, ce qui rend le modèle instable.

## Ce que disent les résultats

**Le Maroc avance, mais les écarts restent.** Entre 2015 et 2023, la production a augmenté dans toutes les régions. Pourtant, les moins riches n'ont pas clairement rattrapé les autres. La croissance nationale profite au pays, mais elle ne suffit pas à réduire les inégalités entre territoires.

**La richesse se concentre là où vivent les gens.** Les régions les plus peuplées produisent le plus, car elles réunissent les travailleurs, les clients et les entreprises. C'est un cercle qui s'entretient : l'activité attire l'activité. Cela ne veut pas dire qu'il suffit d'attirer des habitants pour enrichir une région : il faut aussi des emplois, des services et des entreprises.

**Produire plus ne garantit pas l'emploi.** Le niveau de chômage n'explique pas vraiment la taille de l'économie d'une région. Un territoire peut créer de la richesse sans créer assez de travail pour ses habitants. Croissance et emploi doivent donc être traités comme deux objectifs distincts.

**Être voisin d'une région riche ne suffit pas.** Les régions dynamiques sont souvent proches les unes des autres, mais rien ne montre clairement qu'elles entraînent leurs voisines. L'Oriental et Drâa-Tafilalet l'illustrent : leurs voisines ont une production plus élevée, sans que cela suffise à les tirer vers le haut. Les régions semblent surtout suivre le même rythme national.

**Ce que cela implique.** Il serait risqué de compter sur Casablanca ou Tanger pour développer spontanément le reste du pays. Réduire les écarts demande plutôt des actions adaptées à chaque région, selon ses atouts et ses besoins. À court terme, une stabilisation des écarts paraît plus réaliste qu'un rattrapage rapide.

*Ces conclusions reposent sur douze régions et neuf années : elles donnent des tendances, pas des certitudes.*

## Limites et perspectives

### Limites

- **Peu de régions.** Avec douze régions, un effet du voisinage peut exister sans être détecté.
- **Une période courte et particulière.** Les années 2015 à 2023 comprennent la crise du Covid-19.
- **Deux variables explicatives.** L'investissement, l'éducation et l'infrastructure ne sont pas pris en compte. Les résultats sont donc des associations, et non des liens de cause à effet.
- **Le choix du voisinage.** Les liens entre régions reposent sur les trois plus proches voisines. Une autre définition pourrait modifier les résultats.
- **Une moyenne nationale.** Le modèle estime un effet moyen pour les douze régions, alors que chaque territoire a sa propre réalité.

### Perspectives

- **Une échelle plus fine.** Une analyse par province ou préfecture donnerait plus d'observations et montrerait les écarts à l'intérieur des régions.
- **D'autres liens entre régions.** Les routes, les échanges ou les déplacements pourraient compléter la simple proximité.
- **Le rôle des politiques territoriales.** Il serait utile d'étudier si la régionalisation avancée et la déconcentration administrative aident à réduire les écarts. En 2023, la Cour des comptes constatait que les actions prévues pour la déconcentration n'étaient réalisées qu'à 32 % (Cour des comptes, 2023). En décembre 2024, l'application effective de la Charte de la déconcentration figurait encore parmi les sept défis cités dans le message royal aux Assises de la régionalisation avancée (message royal, 2024).

### Pour aller plus loin

Voir ces publications sur la régionalisation avancée et la déconcentration :

1. Cour des comptes (29 novembre 2023). [Communiqué sur le rapport thématique consacré à la mise en œuvre de la régionalisation avancée](https://www.courdescomptes.ma/wp-content/uploads/2023/11/Communique-regionalisation-Fr.pdf).
2. Message royal aux 2èmes Assises nationales de la régionalisation avancée, Tanger (20 décembre 2024). [Texte intégral](https://maroc.ma/fr/discours-messages-royaux/message-royaux/sm-le-roi-adresse-un-message-aux-participants-aux-2emes-assises-nationales-de-la-regionalisation).
3. Jaïdi, L. (septembre 2025). [La cohésion socio-territoriale : quels impératifs pour la cohérence des politiques publiques ?](https://www.policycenter.ma/sites/default/files/2025-09/PP_32-25%20%28Larabi%20Jai%CC%88di%29.pdf) Policy Center for the New South, Policy Paper 32/25.

## Conclusion

Ce travail cherchait à savoir dans quelle mesure le PIB d'une région marocaine dépend de ses régions voisines, et quel rôle jouent la population et le chômage dans les écarts entre régions.

Les résultats montrent une richesse regroupée dans l'espace : le PIB total est plus élevé au nord et au centre, et plus faible dans les trois régions du Sud. La population est le principal facteur associé au PIB régional, alors que le chômage n'a pas d'effet significatif. L'effet du voisinage paraît fort au départ, mais il n'est plus significatif une fois prise en compte l'évolution commune à toutes les régions. Il n'est donc pas démontré ici, sans être exclu.

Entre 2015 et 2023, aucun rattrapage clair des régions les moins riches par habitant n'est observé. La croissance nationale ne semble donc pas suffire, à elle seule, à réduire les inégalités territoriales, et la proximité d'une région plus riche ne garantit pas le développement. Ces constats invitent à des politiques adaptées à chaque territoire, dans l'esprit de la régionalisation avancée.

## Outils

R : `plm`, `spdep`, `spatialreg`, `sf`, `readxl`.

## Références

1. Discours du Trône (29 juillet 2025). Texte intégral publié par [TelQuel](https://telquel.ma/instant-t/2025/07/29/fete-du-trone-le-roi-mohammed-vi-met-laccent-sur-lemploi-les-services-sociaux-et-le-developpement-regional_1944453/).
2. HCP (2025). [Note d'information sur les comptes régionaux de l'année 2023](https://www.hcp.ma/attachment/2784507/). Reprise par [Le360](https://fr.le360.ma/economie/comptes-regionaux-2023-le-maroc-en-croissance-mais-les-disparites-regionales-saccentuent_KQ7UVWZ4GNF5BF6UNZI4GSKGN4/) le 2 septembre 2025.
3. OCDE (2024). [*Examen de l'OCDE des politiques de l'investissement : Maroc 2024*](https://www.oecd.org/fr/publications/examen-de-l-ocde-des-politiques-de-l-investissement-maroc-2024_e5752331-fr/full-report/component-9.html), chapitre sur le développement territorial.
4. HCP. [Activité, emploi et chômage : résultats annuels 2024](https://www.hcp.ma/file/244731/), tableau 7.1. Chiffres repris par [Maroc Hebdo](https://www.maroc-hebdo.com/article/marche-du-travail-en-2024-casablanca-settat-en-tete-des-actifs-le-chomage-frappe-loriental-et-le-sud-hcp) le 3 février 2025.
5. Royaume du Maroc (2011). [*Constitution du Royaume du Maroc*](https://mjp.univ-perp.fr/constit/ma2011.htm), articles 1 et 142.
6. Commission spéciale sur le modèle de développement (2021). [*Le nouveau modèle de développement : résumé du rapport général*](https://www.hcp.ma/file/243366), p. 22 et 28.
7. Médias24 (19 octobre 2025). [Le Roi préside un Conseil des ministres : développement territorial, PLF 2026, santé, éducation et élections](https://medias24.com/2025/10/19/le-roi-preside-un-conseil-des-ministres-octobre-2025/).
8. Krugman, P. (1991). Increasing Returns and Economic Geography. *Journal of Political Economy*, 99(3), 483-499. [Version NBER](https://www.nber.org/papers/w3275).
9. Tobler, W. R. (1970). A Computer Movie Simulating Urban Growth in the Detroit Region. *Economic Geography*, 46, 234-240. [doi:10.2307/143141](https://doi.org/10.2307/143141).
10. Ouhakki, G., El Kadib, A. et Rais, K. (2022). [Disparités régionales et dépenses publiques au Maroc : une approche par l'économétrie spatiale](https://hal.science/hal-03911488v1). HAL.
11. Rouahi, M. et Abdenour, R. (2025). Regional Disparities in Morocco and Convergence Question. *Economic Alternatives*, 3, 745-772. [doi:10.37075/EA.2025.3.07](https://doi.org/10.37075/EA.2025.3.07).
12. El Mchiouit, A., El Kamli, M. et Elotmani, B. (2025). [Inégalités sociales et croissance économique régionale au Maroc : modélisation spatiale sur données de panel, 2016-2021](https://ijref.org/index.php/public/article/download/147/118). *International Journal of Research in Economics and Finance*, 2(8), 1-14. doi:10.71420/ijref.v2i8.147.
13. Arbouch, M. et Haddad, E. A. (26 septembre 2025). [Regional Inequality in a Growing Economy: The Case of Morocco](https://www.policycenter.ma/publications/regional-inequality-growing-economy-case-morocco). Policy Center for the New South, Policy Brief 45/25.

### Données et méthode

- Haut-Commissariat au Plan. [Données régionales](https://www.hcp.ma/BDS-regionales_a2940.html).
- Tonge, C. (2016). [*Spatial Econometrics in R*](https://rpubs.com/christiantonge/270405). RPubs.
- Boumahdi, I. Scripts R de tests de spécification et de modèles spatiaux en panel. [Site personnel](https://sites.google.com/site/ilyesboumahdi).

[← Tous les projets](/projects/)
