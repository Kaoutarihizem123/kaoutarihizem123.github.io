---
layout: page
title: Analyse économétrique spatiale de panel : déterminants du PIB régional au Maroc
description: "Population, chômage et PIB régional au Maroc : une analyse en économétrie spatiale sur données de panel (2014-2023)" · Projet académique · INSEA · économétrie spatiale de panel sous R
permalink: /projects/analyse-spatiale/
nav: false
---

**Le PIB d'une région dépend-il seulement de ses propres caractéristiques, ou aussi de la situation de ses voisines ?** Ce projet cherche à le mesurer pour les 12 régions du Maroc.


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

## Démarche

1. **Exploration.** Cartes du PIB, lissage spatial (KDE, IDW). Le PIB est très asymétrique : je le passe en logarithme.
2. **Modèle de référence sans espace.** Régression linéaire (MCO) du PIB sur la population et le chômage, en niveau puis en logarithme.
3. **Test de dépendance spatiale.** Indice de Moran, avec une matrice des 3 plus proches voisins et 999 permutations.
4. **Passage au panel.** Sur une seule année, 12 observations ne suffisent pas. J'utilise donc les 10 années.
5. **Choix du modèle.** Test de Hausman (effets fixes ou aléatoires), tests du multiplicateur de Lagrange (type de dépendance spatiale), puis comparaison de 11 modèles par le critère AIC.

Le modèle de base est :

$$\ln(PIB_{it}) = \beta_0 + \beta_1 \ln(POP_{it}) + \beta_2\, CHOM_{it} + \mu_i + \varepsilon_{it}$$

où $$\mu_i$$ représente les caractéristiques propres à chaque région, qui ne changent pas dans le temps.

## Résultats

**Sur une seule année**, le modèle sans espace explique bien le PIB (R² ajusté de 0,92 en logarithme), mais le test de Moran ne détecte pas de dépendance spatiale significative (p > 0,10). Ce résultat vient surtout du faible nombre d'observations.

**Avec le panel**, la dépendance spatiale apparaît clairement :

| Test | Statistique | p-valeur | Conclusion |
|---|---:|---:|---|
| Hausman | 76,24 | < 0,001 | Effets fixes |
| LM erreur spatiale (robuste) | 1,65 | 0,199 | Non significatif |
| LM décalage spatial (robuste) | 34,17 | < 0,001 | Significatif |

Les tests LM orientent vers un modèle à décalage spatial (SAR). Le modèle SDEM obtient cependant le meilleur AIC, juste devant le SAR. Je retiens le SDEM, qui mesure directement l'effet des voisins.

**Comparaison des modèles par AIC (plus la valeur est basse, meilleur est le modèle)**

<svg viewBox="0 0 720 255" role="img" aria-label="Comparaison des modèles par AIC" style="width:100%;max-width:720px;height:auto;font-family:inherit"><text x="238" y="39" text-anchor="end" font-size="15" fill="currentColor" font-weight="700">SDEM, effets fixes</text><rect x="250" y="20" width="371" height="28" rx="4" fill="#B509AC"/><text x="631" y="39" font-size="15" fill="currentColor" font-weight="700">-341,74</text><text x="238" y="85" text-anchor="end" font-size="15" fill="currentColor">SAR, effets fixes</text><rect x="250" y="66" width="363" height="28" rx="4" fill="#9AA3B5"/><text x="623" y="85" font-size="15" fill="currentColor">-334,03</text><text x="238" y="131" text-anchor="end" font-size="15" fill="currentColor">SEM, effets fixes</text><rect x="250" y="112" width="297" height="28" rx="4" fill="#9AA3B5"/><text x="557" y="131" font-size="15" fill="currentColor">-273,63</text><text x="238" y="177" text-anchor="end" font-size="15" fill="currentColor">Effets fixes, sans espace</text><rect x="250" y="158" width="275" height="28" rx="4" fill="#9AA3B5"/><text x="535" y="177" font-size="15" fill="currentColor">-253,44</text><text x="238" y="223" text-anchor="end" font-size="15" fill="currentColor">Effets aléatoires</text><rect x="250" y="204" width="202" height="28" rx="4" fill="#9AA3B5"/><text x="462" y="223" font-size="15" fill="currentColor">-185,62</text></svg>

**Estimation du modèle SDEM à effets fixes**

| Variable | Coefficient | Erreur type | p-valeur |
|---|---:|---:|---:|
| ln(population) | 1,290 *** | 0,179 | < 0,001 |
| Taux de chômage | 0,004 | 0,003 | 0,236 |
| ln(population) des voisins | 1,722 *** | 0,276 | < 0,001 |
| Chômage des voisins | −0,010 * | 0,006 | 0,092 |
| ρ (corrélation spatiale des erreurs) | 0,615 *** | | |

<small>*** p < 0,01 · * p < 0,10</small>

## Ce que disent les résultats

- **Effet de la région elle-même :** quand la population d'une région augmente de 1 %, son PIB augmente d'environ 1,29 %, toutes choses égales par ailleurs.
- **Effet des voisines :** la population des régions voisines a aussi un effet positif et significatif sur le PIB. Le développement d'une région n'est donc pas indépendant de celui de son entourage.
- **Chômage :** son effet direct n'est pas significatif. L'effet du chômage des voisins est négatif, mais seulement au seuil de 10 %.
- **Erreurs :** le coefficient ρ = 0,615 montre que des chocs non observés se transmettent d'une région à l'autre.

Pour les politiques publiques, ces résultats plaident pour des stratégies de développement coordonnées entre régions voisines, plutôt que des politiques pensées région par région.

## Limites

- Avec seulement 12 régions, les tests ont peu de puissance : les résultats sont à lire avec prudence.
- La matrice des 3 plus proches voisins ne reflète pas exactement les frontières réelles.
- Le modèle ne contient que deux variables explicatives : l'investissement, le capital humain ou les infrastructures manquent.

## Pour aller plus loin

Tester d'autres matrices de voisinage (contiguïté, inverse de la distance) et ajouter des variables structurelles comme l'éducation et les infrastructures.

## Outils

R : `spdep`, `spatialreg`, `plm`, `splm`.

## Références

- Haut-Commissariat au Plan, [données régionales](https://www.hcp.ma/BDS-regionales_a2940.html).
- Tonge, C. (2016), [*Spatial Econometrics in R*](https://rpubs.com/christiantonge/270405).
- Boumahdi, I., script R de tests de spécification et de modèles spatiaux en panel.
### Références du contexte
1. Discours du Trône, 29 juillet 2025, texte intégral publié par [TelQuel](https://telquel.ma/instant-t/2025/07/29/fete-du-trone-le-roi-mohammed-vi-met-laccent-sur-lemploi-les-services-sociaux-et-le-developpement-regional_1944453/).
2. HCP (2025). [Note d'information sur les comptes régionaux de l'année 2023](https://www.hcp.ma/attachment/2784507/), reprise par [Le360](https://fr.le360.ma/economie/comptes-regionaux-2023-le-maroc-en-croissance-mais-les-disparites-regionales-saccentuent_KQ7UVWZ4GNF5BF6UNZI4GSKGN4/) le 2 septembre 2025.
3. OCDE (2024). [Examen de l'OCDE des politiques de l'investissement : Maroc 2024](https://www.oecd.org/fr/publications/examen-de-l-ocde-des-politiques-de-l-investissement-maroc-2024_e5752331-fr/full-report/component-9.html), chapitre sur le développement territorial.
4. HCP. [Activité, emploi et chômage : résultats annuels 2024](https://www.hcp.ma/file/244731/), tableau 7.1. Chiffres repris par [Maroc Hebdo](https://www.maroc-hebdo.com/article/marche-du-travail-en-2024-casablanca-settat-en-tete-des-actifs-le-chomage-frappe-loriental-et-le-sud-hcp) le 3 février 2025.
5. [Constitution du Royaume du Maroc](https://mjp.univ-perp.fr/constit/ma2011.htm) (2011), articles 1 et 142.
6. Commission spéciale sur le modèle de développement (2021). [Le nouveau modèle de développement, résumé du rapport général](https://www.hcp.ma/file/243366), p. 22 et 28.
7. Médias24 (19 octobre 2025). [Le Roi préside un Conseil des ministres : développement territorial, PLF 2026, santé, éducation et élections](https://medias24.com/2025/10/19/le-roi-preside-un-conseil-des-ministres-octobre-2025/).
8. Krugman, P. (1991). Increasing Returns and Economic Geography. *Journal of Political Economy*, 99(3), 483-499. [Version NBER](https://www.nber.org/papers/w3275).
9. Tobler, W. R. (1970). A Computer Movie Simulating Urban Growth in the Detroit Region. *Economic Geography*, 46, 234-240. [doi:10.2307/143141](https://doi.org/10.2307/143141).
10. Ouhakki, G., El Kadib, A. et Rais, K. (2022). [Disparités régionales et dépenses publiques au Maroc : une approche par l'économétrie spatiale](https://hal.science/hal-03911488v1).
11. Rouahi, M. et Abdenour, R. (2025). Regional Disparities in Morocco and Convergence Question. *Economic Alternatives*, 3, 745-772. [doi:10.37075/EA.2025.3.07](https://doi.org/10.37075/EA.2025.3.07).
12. El Mchiouit, A., El Kamli, M. et Elotmani, B. (2025). [Inégalités sociales et croissance économique régionale au Maroc : modélisation spatiale sur données de panel, 2016-2021](https://ijref.org/index.php/public/article/download/147/118). *International Journal of Research in Economics and Finance*, 2(8), 1-14. doi:10.71420/ijref.v2i8.147.
13. Arbouch, M. et Haddad, E. A. (26 septembre 2025). [Regional Inequality in a Growing Economy: The Case of Morocco](https://www.policycenter.ma/publications/regional-inequality-growing-economy-case-morocco). Policy Center for the New South, Policy Brief 45/25.
[← Tous les projets](/projects/)
