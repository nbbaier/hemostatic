+++
title = "How it looks"
description = "a page, and the template that lists it."
weight = 2
render = false
+++

`content/notes/arenas.md`:

```
+++
title = "Arenas, briefly"
date = 2026-01-31
+++

Allocate together, free together.
```

`templates/index.html`:

```html
{% for note in site.sections.notes %}
<a href="{{ note.url }}">{{ note.title }}</a> {{ note.date | date("%-d %B %Y") }}
{% endfor %}
```

What comes out:

```html
<a href="/notes/arenas/">Arenas, briefly</a> 31 January 2026
```
