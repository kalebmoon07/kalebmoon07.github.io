---
layout: archive
title: "Teaching"
permalink: /teaching/
author_profile: false
---
(G: Graduate, U: Undergraduate)

{% assign taught_courses = site.teaching | where: "teaching_type", "instructor" | sort: "sequence" | reverse %}
{% assign assistant_courses = site.teaching | where: "teaching_type", "assistant" | sort: "sequence" | reverse %}

{% assign taught_groups = taught_courses | group_by: "institution" %}
{% assign assistant_groups = assistant_courses | group_by: "institution" %}

## Courses Taught

{% for group in taught_groups %}
{% if group.name and group.name != "" %}### @ {{ group.name }}{% endif %}

<ul>
{% for item in group.items %}
  <li><strong>{{ item.title }}</strong>{% if item.display_date %} ({{ item.display_date }}){% endif %}</li>
{% endfor %}
</ul>
{% endfor %}

## Teaching Assistant

{% for group in assistant_groups %}
{% if group.name and group.name != "" %}### @ {{ group.name }}{% endif %}

<ul>
{% for item in group.items %}
  <li><strong>{{ item.title }}</strong>{% if item.display_date %} ({{ item.display_date }}){% endif %}</li>
{% endfor %}
</ul>
{% endfor %}
