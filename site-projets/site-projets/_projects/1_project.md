---
layout: page
title: "Ciblage des aides sociales au Maroc"
description: "Comment identifier les ménages qui ont besoin des aides sociales ? Économétrie et machine learning comparés."
img: assets/img/projet-ciblage.jpg
importance: 1
category: stage
permalink: /projects/ciblage-aides-sociales/
---

<img src="/assets/img/projet-ciblage.jpg" alt="" class="img-fluid rounded" style="max-height: 340px; width: 100%; object-fit: cover; margin-bottom: 1.5rem;">

_Projet de fin d'études · Université Mohammed VI Polytechnique (UM6P-FGSES) · février – juillet 2026_

## Question

Comment identifier les ménages pauvres quand on ne connaît pas directement leur niveau de vie ?

## Données

Enquête ENCDM 2014 et recensement RGPH 2014.

## Méthode

Je prédis le niveau de vie des ménages avec l'approche d'Elbers, Lanjouw et Lanjouw (2003), puis je corrige le biais de retransformation avec l'estimateur de Duan (1983). Je compare ensuite cette approche économétrique avec Random Forest et XGBoost.

## Résultat

Aucune méthode n'est la meilleure sur tous les plans. L'approche économétrique corrigée limite mieux l'erreur d'inclusion, et XGBoost limite mieux l'erreur d'exclusion. Le choix dépend donc de l'erreur que la politique sociale veut éviter en priorité.

## Outils

Python, R.

[← Tous les projets](/projects/)
