---
layout: archive
title: "CV"
permalink: /cv/
author_profile: true
redirect_from:
  - /resume
---

{% include base_path %}

<!-- BEGIN AUTO-SYNC: cv-sections -->

Work experience
======
* **Assistant Professor**, Department of Industrial Engineering ; UNIST (Ulsan National Institute of Science and Technology), Ulsan, Korea (Aug 2026 – present)

* **Postdoctoral Researcher**, Department of Industrial and Management Engineering ; POSTECH (Pohang University of Science and Technology), Pohang, Korea (Aug 2025 – Aug 2026)
  * Advisor: [Prof. Kangbok Lee](https://www.msolab.org/director)

* **Lecturer**, Department of Industrial and Management Engineering ; POSTECH (Pohang University of Science and Technology), Pohang, Korea (Aug 2025 – Aug 2026)

<!-- END AUTO-SYNC: cv-sections -->

Education
======
* Ph.D. in Industrial and Management Engineering, POSTECH (Pohang University of Science and Technology), 2020-2025
  * Thesis: Multilevel Optimization for Precision Medicine: A Boolean Network Control Approach
  * Advisor: [Prof. Kangbok Lee](https://www.msolab.org/director)
* M.S. in Industrial and Management Engineering, POSTECH (Pohang University of Science and Technology), 2018-2020
  * Thesis: Strategic Location Problem for Last-mile Delivery with Relaying Drones
  * Advisor: [Prof. Kangbok Lee](https://www.msolab.org/director)
* B.S. in Industrial and Management Engineering, POSTECH (Pohang University of Science and Technology), 2015-2018

<!-- BEGIN AUTO-SYNC: cv-skills -->

Skills
======
* Language: English (fluent), Korean (native)
* Programming: Python, Java, C, C++, R, SQL, MariaDB, Qt
* Optimization tools: Gurobi, CPLEX, Google OR-Tools, Pyomo, CVX, SCIP, CP Optimizer, Fujitsu DA
* DevOps: Git, GitHub, Docker
* OA & RPA: MS 365, LaTeX, Beamer, TikZ, Markdown, MS Power Automate, Graphviz

<!-- END AUTO-SYNC: cv-skills -->

Publications
======
{% assign cv_journals = site.publications | where: "pub_type", "journal" | sort: "date" | reverse %}
{% assign cv_conferences = site.publications | where: "pub_type", "conference" | sort: "date" | reverse %}
{% assign cv_working = site.publications | where: "pub_type", "working_paper" | sort: "date" | reverse %}
{% assign cv_patents = site.publications | where: "pub_type", "patent" | sort: "date" | reverse %}

## Journal Articles
<ol>
{% for post in cv_journals %}
  <li>
    {{ post.citation }}
    {% if post.doi and post.doi != "" %}<a href="{{ post.paperurl }}">doi: {{ post.doi }}</a>{% endif %}
    {% if post.notes and post.notes.size > 0 %}
    <ul>
      {% for note in post.notes %}
      <li>{{ note }}</li>
      {% endfor %}
    </ul>
    {% endif %}
  </li>
{% endfor %}
</ol>

## Conference Proceedings
<ol>
{% for post in cv_conferences %}
  <li>
    {{ post.citation }}
    {% if post.doi and post.doi != "" %}<a href="{{ post.paperurl }}">doi: {{ post.doi }}</a>{% endif %}
    {% if post.notes and post.notes.size > 0 %}
    <ul>
      {% for note in post.notes %}
      <li>{{ note }}</li>
      {% endfor %}
    </ul>
    {% endif %}
  </li>
{% endfor %}
</ol>

## Working Papers
<ol>
{% for post in cv_working %}
  <li>
    {{ post.citation }}
    {% if post.doi and post.doi != "" %}<a href="{{ post.paperurl }}">doi: {{ post.doi }}</a>{% endif %}
    {% if post.notes and post.notes.size > 0 %}
    <ul>
      {% for note in post.notes %}
      <li>{{ note }}</li>
      {% endfor %}
    </ul>
    {% endif %}
  </li>
{% endfor %}
</ol>

## Patents
<ol>
{% for post in cv_patents %}
  <li>{{ post.citation }}</li>
{% endfor %}
</ol>

Talks
======
{% assign cv_intl_talks = site.talks | where: "talk_type", "conference_international" | sort: "sequence" | reverse %}
{% assign cv_domestic_talks = site.talks | where: "talk_type", "conference_domestic" | sort: "sequence" | reverse %}
{% assign cv_seminar_talks = site.talks | where: "talk_type", "seminar" | sort: "sequence" | reverse %}

## Conference Presentations (International)
<ul>
{% for talk in cv_intl_talks %}
  <li>
    <strong>{{ talk.title }}</strong>, {{ talk.location }} ({{ talk.display_date }})
    <br /><em>{{ talk.event }}</em>
    {% if talk.presenter_note and talk.presenter_note.size > 0 %}
    <ul>
      {% for note in talk.presenter_note %}
      <li>{{ note }}</li>
      {% endfor %}
    </ul>
    {% endif %}
  </li>
{% endfor %}
</ul>

## Conference Presentations (Domestic)
<ul>
{% for talk in cv_domestic_talks %}
  <li>
    <strong>{{ talk.title }}</strong>, {{ talk.location }} ({{ talk.display_date }})
    <br /><em>{{ talk.event }}</em>
    {% if talk.presenter_note and talk.presenter_note.size > 0 %}
    <ul>
      {% for note in talk.presenter_note %}
      <li>{{ note }}</li>
      {% endfor %}
    </ul>
    {% endif %}
  </li>
{% endfor %}
</ul>

## Seminar & Research Talks
<ul>
{% for talk in cv_seminar_talks %}
  <li>
    <strong>{{ talk.title }}</strong>, {{ talk.location }} ({{ talk.display_date }})
    <br /><em>{{ talk.event }}</em>
    {% if talk.presenter_note and talk.presenter_note.size > 0 %}
    <ul>
      {% for note in talk.presenter_note %}
      <li>{{ note }}</li>
      {% endfor %}
    </ul>
    {% endif %}
  </li>
{% endfor %}
</ul>

Teaching
======
{% assign cv_instructor = site.teaching | where: "teaching_type", "instructor" | sort: "sequence" | reverse %}
{% assign cv_assistant = site.teaching | where: "teaching_type", "assistant" | sort: "sequence" | reverse %}

## Instructor
<ul>
{% for item in cv_instructor %}
  <li>
    <strong>{{ item.title }}</strong>{% if item.institution %}, {{ item.institution }}{% endif %}{% if item.display_date %} ({{ item.display_date }}){% endif %}
  </li>
{% endfor %}
</ul>

## Teaching Assistant
<ul>
{% for item in cv_assistant %}
  <li>
    <strong>{{ item.title }}</strong>{% if item.institution %}, {{ item.institution }}{% endif %}{% if item.display_date %} ({{ item.display_date }}){% endif %}
  </li>
{% endfor %}
</ul>
