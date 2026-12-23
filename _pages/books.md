---
layout: default
title: reading
permalink: /books/
nav: true
collection: books
---

<style>
  .reading-shelf { margin: 2rem auto 4rem; letter-spacing: -.025em; }
  .shelf-tools, .shelf-filters, .shelf-row, .shelf-views {
    display: flex;
    align-items: center;
    gap: .7rem;
  }
  .shelf-tools { margin-bottom: .6rem; }
  .shelf-tools h1 { margin: 0; font-size: inherit; }
  .reading-shelf button {
    background: transparent;
    border: 0;
    padding: .25rem 0;
    color: inherit;
    font-weight: 600;
    letter-spacing: inherit;
    cursor: pointer;
  }
  .reading-shelf button[aria-pressed="false"] { opacity: .57; }
  .shelf-tools .shelf-tab { font-size: clamp(1.12rem, 5.4vw, 2rem); letter-spacing: -.055em; }
  .shelf-views { margin-left: auto; padding: 3px; gap: 0; border-radius: 10px; background: #8883; }
  .shelf-views button, .reading-shelf .shelf-search { width: 2rem; height: 2rem; border-radius: 7px; }
  .shelf-views button[aria-pressed="true"] { background: var(--global-bg-color, white); box-shadow: 0 1px 4px #0002; }
  .shelf-filters { gap: 1.3rem; overflow-x: auto; white-space: nowrap; margin-bottom: 1.25rem; }
  .shelf-filters { flex-wrap: wrap; row-gap: .25rem; }
  .shelf-sort { margin-left: auto; white-space: nowrap; }
  .shelf-sort::before {
    content: '';
    display: inline-block;
    width: .8em;
    height: .8em;
    margin-right: .35em;
    border-radius: 50%;
    background: conic-gradient(#ef5044, #ffd34a, #59bb71, #459cee, #a564de, #ef5044);
  }
  .shelf-sort[aria-pressed="true"] { text-decoration: underline; text-underline-offset: .25em; }
  .shelf-sections section + section { margin-top: 1.4rem; }
  .reading-shelf h2 { font-size: 1.1rem; font-weight: 600; margin: 0; letter-spacing: -.045em; }
  .shelf-row {
    position: relative;
    overflow-x: auto;
    padding: 10px 3px;
    scrollbar-width: thin;
    align-items: flex-end;
    gap: 3px;
    user-select: none;
  }
  .shelf-row.dragging, .shelf-row.dragging a { cursor: grabbing; }
  .choice-reads { max-width: 38rem; margin-top: 2rem; }
  .shelf-sections blockquote { margin-block: 2rem; }
  @media (max-width: 480px) {
    .shelf-tools { gap: .4rem; }
  }
  .reading-shelf sup { margin-left: .25em; opacity: .7; }
  .shelf-book {
    flex: none;
    overflow: hidden;
    transition: width .28s cubic-bezier(.22,.7,.25,1);
    position: relative;
    display: block;
    height: calc(var(--height) * .84px);
    width: calc(var(--width) * .84px);
    border-radius: 3px;
    letter-spacing: normal;
    box-shadow: 0 3px 5px #0002;
    text-decoration: none;
  }
  .shelf-spine {
    display: block;
    width: calc(var(--width) * .84px);
    height: 100%;
    font-family: "Helvetica Neue", Helvetica, Arial, sans-serif;
    pointer-events: none;
  }
  .shelf-row:not(.dragging) .shelf-book:is(:hover, :focus-visible) .shelf-spine { visibility: hidden; }
  .covers .shelf-spine { display: none; }
  .shelf-book img {
    display: block;
    width: 100%;
    border-radius: inherit;
    pointer-events: none;
  }
  .reading-shelf:not(.covers) .shelf-book img {
    position: absolute;
    inset: 0;
    height: 100%;
    object-fit: cover;
    opacity: 0;
    transition: opacity .15s ease;
  }
  .reading-shelf:not(.covers) .shelf-book.cover-only,
  .reading-shelf:not(.covers) .shelf-row:not(.dragging) .shelf-book:is(:hover, :focus-visible) {
    width: var(--cover-width, calc(var(--height) * .56px));
  }
  .reading-shelf:not(.covers) .cover-only img,
  .reading-shelf:not(.covers) .shelf-row:not(.dragging) .shelf-book:is(:hover, :focus-visible) img { opacity: 1; }
  .covers .shelf-row { gap: 1rem; align-items: flex-start; }
  .covers .shelf-book { width: min(132px, 38vw); height: auto; background: none; }
  .covers .shelf-book img { height: auto; }
  .reading-shelf [hidden] { display: none; }
  @media (prefers-reduced-motion: reduce) {
    .shelf-book, .shelf-book img { transition: none; }
  }
</style>

{% assign reading = site.books | where: 'status', 'Reading' | reverse %}
{% assign finished = site.books | where: 'status', 'Finished' %}
{% assign categories = site.books | group_by: 'shelf_section' | sort: 'name' %}
<div class="reading-shelf">
  <div class="shelf-tools">
    <h1><button class="shelf-tab" aria-pressed="true" aria-controls="shelf-books">Book</button></h1>
    <button class="shelf-tab" aria-pressed="false" aria-controls="choice-reads">Choice Reads</button>
    <div class="shelf-views" role="group" aria-label="Book display">
      <button aria-label="Spines" title="Spines" aria-pressed="true"><i class="fa-solid fa-chart-simple" aria-hidden="true"></i></button>
      <button aria-label="Covers" title="Covers" aria-pressed="false"><i class="fa-regular fa-rectangle-list" aria-hidden="true"></i></button>
    </div>
    {% if site.search_enabled %}
      <button class="shelf-search" aria-label="Search books" title="Search books"><i class="fa-solid fa-magnifying-glass" aria-hidden="true"></i></button>
    {% endif %}
  </div>
  <div id="shelf-books">
    <div class="shelf-filters">
      <button data-category="" aria-pressed="true">All<sup>{{ site.books.size }}</sup></button>
      {% for category in categories %}
        <button data-category="{{ category.name | escape }}" aria-pressed="false">{{ category.name | escape }}<sup>{{ category.size }}</sup></button>
      {% endfor %}
      <button class="shelf-sort" aria-pressed="false">Sort by color</button>
    </div>
    <div class="shelf-sections">
    {% assign sections = 'To Read,Read,In Progress' | split: ',' %}
    {% for heading in sections %}
      {% if heading == 'To Read' %}
        {% assign entries = site.books | where: 'status', 'To Read' %}
      {% elsif heading == 'In Progress' %}
        {% assign entries = reading %}
      {% else %}
        {% assign entries = finished %}
      {% endif %}
      {% if entries.size > 0 %}
        <section>
          <h2>{{ heading }}<sup>{{ entries.size }}</sup></h2>
          <div class="shelf-row" tabindex="0" role="region" aria-label="{{ heading }} books">
            {% for book in entries %}
              {% assign cover = book.cover %}
              {% unless cover contains '://' %}
                {% assign cover = cover | relative_url %}
              {% endunless %}
              {% capture label %}{{ book.title }} — {{ book.author }}{% endcapture %}
              {% assign spine = site.data.book_spines[book.isbn] %}
              {% assign art = site.data.book_spine_art[book.isbn] %}
              {% assign escaped_cover = cover | escape %}
              <a class="shelf-book{% unless art %} cover-only{% endunless %}"
                style="--height: {{ spine.height | default: 210 }}; --width: {{ spine.width | default: 22 }};"
                href="{{ book.url | relative_url }}" data-color="{{ spine.main_color | escape }}" data-category="{{ book.shelf_section | escape }}" aria-label="{{ label | escape }}">
                {% if art %}
                  <svg class="shelf-spine" aria-hidden="true" viewBox="0 0 {{ spine.width }} {{ spine.height }}">{{ art | replace: '__COVER__', escaped_cover | strip_newlines }}</svg>
                {% endif %}
                <img src="{{ escaped_cover }}" alt="">
              </a>
            {% endfor %}
          </div>
        </section>
        {% if heading == 'Read' %}
          <blockquote>
            <p>What an astonishing thing a book is. It's a flat object made from a tree with flexible parts on which are imprinted lots of funny dark squiggles. But one glance at it and you're inside the mind of another person, maybe somebody dead for thousands of years. Across the millennia, an author is speaking clearly and silently inside your head, directly to you. Writing is perhaps the greatest of human inventions, binding together people who never knew each other, citizens of distant epochs. Books break the shackles of time. A book is proof that humans are capable of working magic.</p>
            <cite>Carl Sagan, Cosmos, Part 11: The Persistence of Memory (1980)</cite>
          </blockquote>
        {% endif %}
      {% endif %}
    {% endfor %}
    </div>
  </div>
  <div id="choice-reads" class="choice-reads" hidden>
    {% assign has_choices = false %}
    {% for book in site.books %}
      {% if book.thoughts and book.thoughts != "" %}
        {% assign has_choices = true %}
        <article>
          <h2><a href="{{ book.url | relative_url }}">{{ book.title | escape }}</a></h2>
          {{ book.thoughts | markdownify }}
        </article>
      {% endif %}
    {% endfor %}
    {% unless has_choices %}<p>No choice reads yet.</p>{% endunless %}
  </div>
</div>

<script>
  (() => {
    const shelf = document.querySelector('.reading-shelf');
    const filters = shelf.querySelectorAll('button[data-category]');
    const books = shelf.querySelectorAll('.shelf-book');
    const views = shelf.querySelectorAll('.shelf-views button');
    const tabs = shelf.querySelectorAll('.shelf-tab');

    // Follow the color wheel, then light-to-dark neutrals and unknown colors.
    function colorOrder(hex) {
      if (!/^[0-9a-f]{6}$/i.test(hex)) return Infinity;
      const [r, g, b] = hex.match(/../g).map(pair => parseInt(pair, 16));
      const high = Math.max(r, g, b);
      const low = Math.min(r, g, b);
      const range = high - low;
      const lightness = (high + low) / 510;
      if (range < 25) return 360 + (1 - lightness);
      const sector = high === r ? (g - b) / range
        : high === g ? 2 + (b - r) / range : 4 + (r - g) / range;
      // Group nearby hues and order each group by lightness.
      return Math.round((sector * 60 + 360) / 15) % 24 * 15 + (1 - lightness);
    }

    const colorToggle = shelf.querySelector('.shelf-sort');
    const orders = Array.from(shelf.querySelectorAll('.shelf-row'), row => {
      const original = Array.from(row.children);
      const byColor = original.slice().sort((a, b) => colorOrder(a.dataset.color) - colorOrder(b.dataset.color));
      return { row, original, byColor };
    });
    colorToggle.addEventListener('click', () => {
      const active = colorToggle.getAttribute('aria-pressed') !== 'true';
      colorToggle.setAttribute('aria-pressed', String(active));
      for (const { row, original, byColor } of orders) {
        row.append(...(active ? byColor : original));
        row.scrollLeft = 0;
      }
    });

    function selectTab(selected) {
      for (const tab of tabs) {
        tab.setAttribute('aria-pressed', tab === selected);
        document.getElementById(tab.getAttribute('aria-controls')).hidden = tab !== selected;
      }
    }
    tabs.forEach(tab => tab.addEventListener('click', () => selectTab(tab)));
    views.forEach(view => view.addEventListener('click', () => {
      selectTab(tabs[0]);
      views.forEach(button => button.setAttribute('aria-pressed', button === view));
      shelf.classList.toggle('covers', view === views[1]);
    }));

    function connectSearch() {
      const palette = document.querySelector('ninja-keys');
      const search = shelf.querySelector('.shelf-search');
      if (!palette || !search) return;

      // Use the same component with a separate index and no global shortcut.
      const bookPalette = document.createElement('ninja-keys');
      bookPalette.openHotkey = '';
      bookPalette.placeholder = 'Search books by title or author';
      bookPalette.data = Array.from(books, book => ({
        id: 'book-' + book.pathname,
        title: book.getAttribute('aria-label'),
        section: 'Books',
        handler: () => window.location.assign(book.href),
      }));
      document.body.append(bookPalette);
      search.addEventListener('click', () => {
        bookPalette.classList.toggle('dark', palette.classList.contains('dark'));
        bookPalette.open();
      });
    }
    window.addEventListener('load', () => customElements.whenDefined('ninja-keys').then(connectSearch));

    // Fit lettering to its allotted length without distorting the glyphs.
    const measure = document.createElement('canvas').getContext('2d');
    for (const text of shelf.querySelectorAll('text[data-fit]')) {
      measure.font = text.getAttribute('font-weight') + ' 100px ' + text.getAttribute('font-family');
      const limit = 100 * Number(text.dataset.fit) / measure.measureText(text.textContent).width;
      text.setAttribute('font-size', Math.min(Number(text.getAttribute('font-size')), limit));
    }

    for (const book of books) {
      const cover = book.querySelector('img');
      function measureCover() {
        if (!cover.naturalHeight) return;
        const ratio = cover.naturalWidth / cover.naturalHeight;
        book.style.setProperty('--cover-width', 'calc(var(--height) * ' + (ratio * .84) + 'px)');
      }
      if (cover.complete) measureCover();
      else cover.addEventListener('load', measureCover, { once: true });
    }

    for (const row of shelf.querySelectorAll('.shelf-row')) {
      let drag;
      row.addEventListener('dragstart', event => event.preventDefault());
      row.addEventListener('pointerdown', event => {
        if (event.pointerType !== 'mouse' || event.button !== 0 || row.scrollWidth <= row.clientWidth) return;
        drag = { x: event.clientX, scroll: row.scrollLeft };
      });
      row.addEventListener('pointermove', event => {
        if (!drag || !(event.buttons & 1)) return;
        const distance = event.clientX - drag.x;
        if (!row.hasPointerCapture(event.pointerId)) {
          if (Math.abs(distance) < 5) return;
          row.setPointerCapture(event.pointerId);
          row.classList.add('dragging');
        }
        row.scrollLeft = drag.scroll - distance;
      });
      function endDrag() {
        drag = null;
        row.classList.remove('dragging');
      }
      row.addEventListener('pointerup', endDrag);
      row.addEventListener('pointercancel', endDrag);
      row.addEventListener('lostpointercapture', endDrag);
      row.addEventListener('pointerleave', endDrag);
    }

    // Keep an expanding cover at the right edge inside its own scroll container.
    const expansion = new ResizeObserver(entries => {
      if (shelf.classList.contains('covers')) return;
      for (const { target: book } of entries) {
        if (!book.matches(':hover, :focus-visible')) continue;
        const row = book.parentElement;
        if (row.classList.contains('dragging')) continue;
        const overflow = book.offsetLeft + book.offsetWidth - row.scrollLeft - row.clientWidth;
        if (overflow > 0) row.scrollLeft += overflow;
      }
    });
    books.forEach(book => expansion.observe(book));

    function updateShelf(category) {
      for (const book of books) {
        book.hidden = category !== '' && book.dataset.category !== category;
      }
      for (const section of shelf.querySelectorAll('section')) {
        const count = section.querySelectorAll('.shelf-book:not([hidden])').length;
        section.hidden = count === 0;
        section.querySelector('sup').textContent = count;
      }
    }

    filters.forEach(button => button.addEventListener('click', () => {
      filters.forEach(filter => filter.setAttribute('aria-pressed', filter === button));
      updateShelf(button.dataset.category);
    }));
  })();
</script>
