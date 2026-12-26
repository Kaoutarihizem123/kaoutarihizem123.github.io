---
layout: page
title: projets
permalink: /projects/
description: Cliquez sur un titre pour voir les détails du projet.
nav: true
nav_order: 3
_styles: >
  .projet { border-bottom: 1px solid var(--global-divider-color); }
  .projet summary { cursor: pointer; padding: 1rem 0; font-size: 1.15rem; font-weight: 500; list-style: none; display: flex; justify-content: space-between; gap: 1rem; }
  .projet summary::-webkit-details-marker { display: none; }
  .projet summary::after { content: "+"; color: var(--global-theme-color); font-size: 1.5rem; line-height: 1.2; }
  .projet[open] summary::after { content: "–"; }
  .projet summary:hover, .projet[open] summary { color: var(--global-theme-color); }
  .projet .contenu { padding: 0 0 1.25rem 0; }
  .projet .lieu { color: var(--global-text-color-light); }
---

<h2>Recherche et stages</h2>
<details class="projet">
<summary>Ciblage des aides sociales au Maroc</summary>
<div class="contenu">
<p class="lieu">Projet de fin d'études · Université Mohammed VI Polytechnique (UM6P-FGSES) · février – juillet 2026</p>
<p><strong>Question.</strong> Comment identifier les ménages pauvres quand on ne connaît pas directement leur niveau de vie ?</p>
<p><strong>Données.</strong> Enquête ENCDM 2014 et recensement RGPH 2014.</p>
<p><strong>Méthode.</strong> Je prédis le niveau de vie des ménages avec l'approche d'Elbers, Lanjouw et Lanjouw (2003), puis je corrige le biais de retransformation avec l'estimateur de Duan (1983). Je compare ensuite cette approche économétrique avec Random Forest et XGBoost.</p>
<p><strong>Résultat.</strong> Aucune méthode n'est la meilleure sur tous les plans. L'approche économétrique corrigée limite mieux l'erreur d'inclusion, et XGBoost limite mieux l'erreur d'exclusion. Le choix dépend donc de l'erreur que la politique sociale veut éviter en priorité.</p>
<p><strong>Outils.</strong> Python, R.</p>
</div>
</details>
<details class="projet">
<summary>Départs anticipés à la retraite, régime RCAR</summary>
<div class="contenu">
<p class="lieu">Stage · Caisse de Dépôt et de Gestion (CDG) · juillet – août 2025</p>
<p><strong>Question.</strong> Pourquoi certains affiliés partent-ils avant l'âge légal, et peut-on prédire l'âge de départ ?</p>
<p><strong>Données.</strong> Base administrative du régime : nettoyage, traitement des valeurs manquantes et aberrantes, visualisation.</p>
<p><strong>Méthode.</strong> Une régression logistique identifie les déterminants du départ anticipé. Un modèle de survie AFT log-logistique prédit l'âge de départ. Je l'ai choisi parce que les données sont censurées et que l'hypothèse des risques proportionnels du modèle de Cox n'était pas vérifiée.</p>
<p><strong>Résultats.</strong> Ils ne sont pas présentés ici, par respect de la confidentialité des données.</p>
<p><strong>Outils.</strong> R, Python.</p>
</div>
</details>
<details class="projet">
<summary>AIRESS Veille : trouver les opportunités de recherche</summary>
<div class="contenu">
<p class="lieu">UM6P – AIRESS · février – juillet 2026</p>
<p><strong>Problème.</strong> Les appels à projets, les bourses et les financements sont dispersés sur de nombreux sites.</p>
<p><strong>Solution.</strong> Un outil qui collecte automatiquement ces opportunités (API, flux RSS, pages web), les classe par discipline et repère celles qui sont nouvelles ou modifiées.</p>
<p><strong>Méthode.</strong> Le classement compare le sens des textes grâce à un modèle de langue multilingue. Les résultats sont enregistrés dans une base de données et affichés dans un tableau de bord.</p>
<p><strong>Outils.</strong> Python, SQLite, Streamlit.</p>
</div>
</details>
<h2 style="margin-top: 2.5rem;">Projets académiques</h2>
<details class="projet">
<summary>Analyse économétrique spatiale du PIB régional au Maroc</summary>
<div class="contenu">
<p><strong>Question.</strong> Dans quelle mesure le PIB d'une région marocaine dépend-il de ses régions voisines, et quel rôle jouent la population et le chômage ?</p>
<p><strong>Données.</strong> PIB, population et taux de chômage des 12 régions du Maroc, 2015-2023, soit 108 observations (Haut-Commissariat au Plan).</p>
<p><strong>Méthode.</strong> Démarche ascendante en 8 étapes : modèle groupé, effets fixes, test de Moran, modèles spatiaux (SAR, SEM, SARAR), puis ajout d'effets annuels.</p>
<p><strong>Résultat.</strong> Les régions voisines ont souvent des niveaux de PIB similaires. La population est le principal facteur associé au PIB, alors que le chômage n'a pas d'effet significatif. Une fois l'évolution commune à toutes les régions prise en compte, l'effet du voisinage n'est plus significatif. Aucun rattrapage clair des régions les moins riches par habitant n'est observé.</p>
<p><strong>Outil.</strong> R.</p>
<p><a href="/projects/analyse-spatiale/">Voir le projet en détail →</a></p>
</div>
</details>
<details class="projet">
<summary>Évaluation de la viabilité de la dette extérieure à l'aide de méthodes d'apprentissage automatique</summary>
<div class="contenu">
<p class="lieu">Projet de groupe · INSEA · décembre 2025</p>
<p><strong>Question.</strong> Dans quelle mesure les méthodes d'apprentissage automatique peuvent-elles être appliquées efficacement à l'analyse économique ? La viabilité de la dette extérieure est utilisée comme étude de cas, en s'appuyant sur les évaluations du FMI comme référence.</p>
<p><strong>Données.</strong> Indicateurs macroéconomiques de la Banque mondiale et classifications de la viabilité de la dette du FMI, pour 40 pays de 2008 à 2024 (672 observations).</p>
<p><strong>Méthode.</strong> L'analyse compare un modèle de régression logistique à trois méthodes d'apprentissage automatique couramment utilisées : Random Forest, XGBoost et LightGBM. L'objectif n'est pas d'identifier un modèle prédictif « parfait », mais d'évaluer leur pertinence, leur performance et leur utilité.</p>
<p><strong>Résultat.</strong> Random Forest obtient le meilleur F1 (0,815) : il détecte 55 des 64 cas à risque, avec 16 fausses alertes. La dette extérieure est la variable la plus importante dans l'ensemble des modèles. Les scores baissent toutefois sur les années récentes.</p>
<p><strong>Outil.</strong> Python.</p>
<p><a href="/projects/soutenabilite-dette/">Voir le projet en détail →</a></p>
</div>
</details>
<details class="projet">
<summary>Hausse du prix du pétrole et économie marocaine</summary>
<div class="contenu">
<p><strong>Question.</strong> Comment une hausse du prix mondial de l'énergie se transmet-elle à l'économie marocaine ?</p>
<p><strong>Données.</strong> Matrice de comptabilité sociale du Maroc, 2019.</p>
<p><strong>Méthode.</strong> Un modèle d'équilibre général calculable, avec quatre branches : énergie, transport, industrie, agriculture et services. Je simule une hausse de 30 % du prix mondial de l'énergie.</p>
<p><strong>Outil.</strong> GAMS.</p>
</div>
</details>
