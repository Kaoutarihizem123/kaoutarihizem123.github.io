---
layout: page
title: projets
permalink: /projects/
description: Cliquez sur un projet pour voir les détails.
nav: true
nav_order: 3
---

<div class="projects">
<h2 class="category">recherche et stages</h2>
{% assign liste = site.projects | where: "category", "stage" | sort: "importance" %}
<div class="row row-cols-1 row-cols-md-3">
{% for project in liste %}
{% include projects.liquid %}
{% endfor %}
</div>
<h2 class="category">projets académiques</h2>
{% assign liste = site.projects | where: "category", "academique" | sort: "importance" %}
<div class="row row-cols-1 row-cols-md-3">
{% for project in liste %}
{% include projects.liquid %}
{% endfor %}
</div>
</div>
