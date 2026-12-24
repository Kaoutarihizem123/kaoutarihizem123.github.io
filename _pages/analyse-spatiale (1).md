---
layout: page
title: Dépendance spatiale et PIB régional au Maroc
description: Projet académique · INSEA · économétrie spatiale de panel sous R
permalink: /projects/analyse-spatiale/
nav: false
---

**Le PIB d'une région dépend-il seulement de ses propres caractéristiques, ou aussi de la situation de ses voisines ?** Ce projet cherche à le mesurer pour les 12 régions du Maroc.

## Pourquoi cette question

Les écarts de développement entre les régions marocaines sont importants : Casablanca-Settat produit à elle seule environ un tiers du PIB national. Les modèles économétriques classiques traitent chaque région comme isolée. Pourtant, une région peut profiter du dynamisme de ses voisines, par les échanges, l'emploi ou la diffusion des technologies. Si c'est le cas, un modèle qui ignore l'espace donne des résultats biaisés.

## Données

Un panel équilibré de 12 régions (découpage de 2015) sur 10 ans, de 2014 à 2023, soit 120 observations. Source : Haut-Commissariat au Plan.

| Variable | Minimum | Médiane | Moyenne | Maximum |
|---|---:|---:|---:|---:|
| PIB (millions de DH) | 9 091 | 72 601 | 99 880 | 477 082 |
| Population | 141 981 | 2 662 933 | 2 950 050 | 7 688 562 |
| Taux de chômage (%) | 5,32 | 11,90 | 12,64 | 23,10 |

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

[← Tous les projets](/projects/)
