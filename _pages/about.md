---
layout: about
title: about
permalink: /
subtitle:

profile:
  align: left
  image: sam_prof_pic.jpg
  image_circular: false # crops the image to make it circular
  # more_info: >-
  #   <style>
  #     .profile:has(.profile-photo-caption) > figure { margin-bottom: 0.25rem; }
  #     .profile > .more-info:has(.profile-photo-caption) { margin-top: 0; }
  #   </style>
  #   <p class="profile-photo-caption" style="margin-top: 0; text-align: center; font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace; font-size: 0.8rem; line-height: 1.3;">
  #     &lt;a person rides an escalator under colorful lights&gt;
  #   </p>

selected_papers: false # includes a list of papers marked as "selected={true}"
social: true # includes social icons at the bottom of the page

announcements:
  enabled: true # includes a list of news items
  scrollable: true # adds a vertical scroll bar if there are more than 3 news items
  limit: 5 # leave blank to include all the news in the `_news` folder

latest_posts:
  enabled: true
  scrollable: true # adds a vertical scroll bar if there are more than 3 new posts items
  limit: 3 # leave blank to include all the blog posts

teaching:
  enabled: true
  scrollable: true
  limit: 3
---

Hi! I am an undergraduate in Computer Science & Engineering at the University of Washington. I am currently the Executive Director of [TEDxUofW](https://tedxatuofw.org/) and I lead the tech, video, and photo subteams. Our [talks](https://www.youtube.com/watch?v=on1L_jblaw8) received over 1.5 million views in 2026. We are currently building ML systems to accelerate event media post-processing for our 2027 conference.

Previously, I worked on robotics within the Molmospaces ecosystem at the [Allen Insitute for AI](https://allenai.org/) as a student collaborator, developing retrieval-based imitation learning methods. Next autumn, I will be joining the [YSEP Visiting Researcher Program](https://www.titech.ac.jp/english/international-student-exchange/prospective-students/non-degree/ysep) at the [Tokyo Institute of Science and Technology](https://www.titech.ac.jp/).

Some of my current interests include:

<style>
  .post article ul {
    display: flow-root;
    padding-inline-start: 1.25rem;
  }
</style>

<ul>
  <li><strong>Reinforcement Learning</strong> and <strong>Post-training</strong> — exploring how verifiable rewards and feedback from humans and AI systems shape what models learn.</li>
  <li><strong>Personalization</strong> and <strong>Communication</strong> — teaching models to become better collaborators, communicators, and team players to accelerate understanding in addition to output.</li>
</ul>

{% if page.teaching.enabled and site.teachings.size > 0 %}
{% assign courses = site.teachings | sort: "completion_month" | reverse %}
{% assign course_limit = page.teaching.limit | default: courses.size %}

  <div class="clearfix" style="clear: both;">
    <h2>teaching</h2>
    <div{% if page.teaching.scrollable %} style="max-height: 12rem; overflow-y: auto;"{% endif %}>
      <table class="table table-sm table-borderless">
        <tbody>
          {% for course in courses limit: course_limit %}
            <tr>
              <th scope="row" class="text-nowrap">{{ course.term | escape }}</th>
              <td><a href="{{ course.website | escape }}">{{ course.title | escape }}</a> · {{ course.role | escape }}</td>
            </tr>
          {% endfor %}
        </tbody>
      </table>
    </div>
  </div>
{% endif %}
