---
layout: page
permalink: /teaching/
title: teaching
description: Courses that I have TAed for or otherwise supported.
nav: true
nav_order: 6
calendar: true
---

Much of my love for learning comes from the people who taught me. I've been fortunate to have teachers, advisors, and professors who took supported my learning and encouraged my curiosity. I hope to give my students that same experience and inspire them to pass it on to others.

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
