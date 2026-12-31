+++
title = "Template reference"
description = "Every value and filter a template can use."
group = "Reference"
weight = 7
+++

## Values

| Name | What it has |
| --- | --- |
| `page` | Everything in the page's front matter, and the fields below |
| `site` | Your settings, plus `pages`, `sections` and `tags` |
| `data` | Your data files: `data/papers.toml` is `data.papers` |
| `tag` | In `tag.html`: the tag being shown |

### Fields of a page

| Name | Meaning |
| --- | --- |
| `content` | The page's text, as HTML |
| `summary` | The part before `<!-- more -->`, as HTML |
| `url` | Its address on the site, with the path in `base_url` |
| `permalink` | Its full address |
| `slug`, `section`, `file` | The last part of its address, its first folder, and its source file |
| `words`, `minutes` | Its length, and the time to read it at 200 words a minute |
| `previous`, `next` | The pages on either side of it in its section |

### Lists of pages

- `site.pages` is every page.
- `site.sections.posts` is the pages in `content/posts/`, without its `index.md`.
- `site.tags` is a list of tags, each with `name`, `slug`, `url` and `pages`.

They're sorted by `weight`, then newest first, then by file name.

## Filters

A filter follows a `|`, and filters can be chained: `{{ page.title | lower | replace(" ", "_") }}`.

### Text

| Filter | Result |
| --- | --- |
| `upper`, `lower`, `trim` | As you'd expect |
| `replace("a", "b")` | Every `a` turned into `b` |
| `truncate(160)` | At most that many characters, cut at a word and ended with `…` |
| `slugify` | `Hello, World` as `hello-world` |
| `strip_tags` | The text without its HTML tags |
| `date("%-d %B %Y")` | `2026-01-31` as `31 January 2026` |

### HTML

| Filter | Result |
| --- | --- |
| `safe` | The text as it is, not escaped |
| `escape` | The text, escaped |
| `markdown`, `inline_markdown` | Markdown as HTML. The second leaves out the `<p>` |
| `json` | The value as JSON, safe inside a `<script>` |

### Addresses

| Filter | Result |
| --- | --- |
| `url` | The path with the path in `base_url` in front |
| `absolute_url` | The full address |

Use `url` for every path you write in a template, such as `{{ "/style.css" | url }}`. The site then works at `example.com` and at `example.com/project`.

### Lists

| Filter | Result |
| --- | --- |
| `length`, `first`, `last` | As you'd expect |
| `join(", ")` | One text |
| `sort`, `sort("title")` | Sorted, by a field if you name one |
| `reverse`, `limit(5)` | Turned around, or only the first five |
| `where("lang", "en")` | Only the items whose `lang` is `en`, or whose list has it. `where("lang")` keeps those that have one |
| `group_by("year")` | A list of groups, each with a `name` and `items` |

`group_by("date", 4)` uses only the first four characters, which groups by year:

```html
{% for year in site.sections.posts | group_by("date", 4) %}
<h2>{{ year.name }}</h2>
  {% for post in year.items %}
  <a href="{{ post.url }}">{{ post.title }}</a>
  {% endfor %}
{% endfor %}
```

### Anything

`default("…")` is used when a value is empty or missing.
