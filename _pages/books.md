---
layout: page
title: reading
permalink: /books/
nav: true
collection: books
---

<style>
  .book-year + .book-year {
    margin-block-start: 2.5rem;
  }

  .book-year h2 {
    margin-block: 0 1rem;
  }

  .book-covers {
    display: flex;
    flex-wrap: wrap;
    align-items: flex-start;
    gap: 1rem;
  }

  .book-covers img {
    display: block;
    width: 132px;
    height: auto;
  }
</style>

{% assign in_progress = site.books | where: 'status', 'Reading' | reverse %}
{% if in_progress.size > 0 %}
<section aria-labelledby="in-progress-heading">
  <h2 id="in-progress-heading">In progress</h2>
  <div class="book-covers">
    {% for book in in_progress -%}
      <a href="{{ book.url | relative_url }}">
        <img src="{{ book.cover | relative_url }}" alt="{{ book.title | escape }} cover">
      </a>
    {% endfor -%}
  </div>
</section>
{% endif %}

> What an astonishing thing a book is. It's a flat object made from a tree with flexible parts on which are imprinted lots of funny dark squiggles. But one glance at it and you're inside the mind of another person, maybe somebody dead for thousands of years. Across the millennia, an author is speaking clearly and silently inside your head, directly to you. Writing is perhaps the greatest of human inventions, binding together people who never knew each other, citizens of distant epochs. Books break the shackles of time. A book is proof that humans are capable of working magic.
>
> -- Carl Sagan, Cosmos, Part 11: The Persistence of Memory (1980)

{% assign finished = site.books | where: 'status', 'Finished' | sort: 'finished' | reverse %}
{% assign reading_years = finished | group_by_exp: 'book', "book.finished | date: '%Y'" %}
{% for year in reading_years %}
<section class="book-year" aria-labelledby="books-{{ year.name }}">
  <h2 id="books-{{ year.name }}">{{ year.name }}</h2>
  <div class="book-covers">
    {% for book in year.items -%}
      <a href="{{ book.url | relative_url }}">
        {% assign cover = book.cover %}
        {% unless cover contains '://' %}
          {% assign cover = cover | relative_url %}
        {% endunless %}
        <img src="{{ cover | escape }}" alt="{{ book.title | escape }} cover" loading="lazy">
      </a>
    {% endfor -%}
  </div>
</section>
{% endfor %}
