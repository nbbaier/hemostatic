+++
title = "Templates"
description = "A small part of Jinja's language, for turning pages into HTML."
group = "Learn"
weight = 4
+++

## Which template a page uses

A page uses the `template` in its front matter, or else the first of these that exists:

| Page | Templates tried |
| --- | --- |
| The home page | `index.html`, `page.html` |
| `posts/index.md` | `posts/index.html`, `section.html`, `page.html` |
| Other pages in `posts/` | `posts/page.html`, `page.html` |

Two more are optional. `tag.html` makes a page at `/tags/name/` for each tag, and `404.html` makes `/404.html`.

## Printing

`{{ … }}` prints a value. Text is escaped as it is printed, so a title with `<` in it is safe. A page's `content` is already HTML, and stays that way.

```html
<h1>{{ page.title }}</h1>
{{ page.content }}
```

A name that doesn't exist is an error, so typos show up. A field that's missing prints nothing: `{{ page.subtitle }}` is empty on a page that has none.

## Conditions and loops

```html
{% if page.date %}
<time datetime="{{ page.date }}">{{ page.date | date("%-d %B %Y") }}</time>
{% elif page.draft %}
Draft
{% endif %}

{% for post in site.sections.posts %}
<a href="{{ post.url }}">{{ post.title }}</a>{% if not loop.last %}, {% endif %}
{% else %}
Nothing yet.
{% endfor %}
```

`else` in a loop is for an empty list. Inside a loop there are `loop.index`, `loop.index0`, `loop.first`, `loop.last` and `loop.length`. To go through names and values, write `{% for name, value in data.links %}`.

## Sharing a layout

`templates/base.html` has the parts every page shares, with a `block` where they differ:

```html
<!doctype html>
<title>{{ page.title }} · {{ site.title }}</title>
<link rel="stylesheet" href="{{ "/style.css" | url }}">
{% block main %}{% endblock %}
```

`templates/page.html` fills it in:

```html
{% extends "base.html" %}
{% block main %}
{{ page.content }}
{% endblock %}
```

`{% include "footer.html" %}` puts another template in place. `{% set name = value %}` names a value.

## Operators

`+ - * / %` for numbers, `~` to join text, `== != < > <= >=`, `in`, `and`, `or` and `not`.

## Space

A tag alone on its line leaves no blank line behind. `{%-` and `-%}` also trim the space around them. `{# … #}` is a comment, and isn't in the finished page.

The [template reference](reference.md) lists every value and filter.
