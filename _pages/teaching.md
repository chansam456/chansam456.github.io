---
layout: page
permalink: /teaching/
title: teaching
description: Courses that I have TAed for or otherwise supported.
nav: true
nav_order: 6
calendar: true
---

I believe that education has been a core part of my life and I have been fortunate to have been supported by many great teachers, advisors, and professors up to this point. Through my teaching roles, I hope to give back by instilling the same love for learning in others, too.

{% assign courses = site.teachings | sort: "completion_month" | reverse %}
{% assign sections = 'uw,grc,other' | split: ',' %}

{% for section in sections %}
{% assign entries = courses | where: 'institution', section %}
{% if entries.size > 0 %}

<h2>{% if section == 'uw' %}University of Washington{% elsif section == 'grc' %}Green River College{% else %}Other teaching{% endif %}</h2>

<ul>
  {% for course in entries %}
    <li>
      {% if course.website and course.website != empty %}
        <a href="{{ course.website | escape }}">{{ course.title | escape }}</a>
      {% else %}
        {{ course.title | escape }}
      {% endif %}
      · {{ course.role | escape }}
      · {{ course.term | escape }}
    </li>
  {% endfor %}
</ul>

{% endif %}
{% endfor %}
