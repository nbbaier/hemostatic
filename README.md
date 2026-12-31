# hemostatic

A static site generator written in [Blood](https://blood-lang.org). It turns Markdown, data files and
templates into a folder of plain HTML. The command is `hemo`.

It's one program with no runtime to install. A 2,000-page test site builds in 0.7 seconds from scratch, and in
0.1 seconds when nothing has changed (measured on Linux).

The [documentation](https://nbbaier.github.io/hemostatic/) is itself built with hemostatic, from [`docs/`](docs).

## Install

You need Blood; this repository pins version 0.0.28, which `blood` offers to download.

```sh
./install.sh            # builds hemo and puts it in ~/.local/bin
./install.sh DIR        # or somewhere else
```

## Use

```sh
hemo init my-site       # a small working site to start from
hemo serve my-site      # preview at http://localhost:4000, reloading as you edit
hemo build my-site      # write the finished site to my-site/public
hemo check my-site      # list links inside the site that lead nowhere
```

`serve` includes drafts and writes nothing to disk. `build` leaves drafts out unless you pass `--drafts`, and
`--base-url URL` stands in for the `base_url` in the settings.

## A site

```
hemostatic.toml    settings
content/           Markdown pages; pictures can sit next to them
templates/         HTML templates
data/              TOML, YAML or JSON, for templates to use
static/            files copied as they are
```

### Settings

| Name | Default | Meaning |
| --- | --- | --- |
| `title`, `author` | | Used in the feed, and by your templates |
| `base_url` | | The site's address, such as `https://example.com` or `https://example.com/blog` |
| `output` | `"public"` | Where the finished site goes |
| `highlight` | `true` | Mark up code blocks for colouring (`.hl-keyword`, `.hl-string`, …) |
| `feed` | `true` | Write `feed.xml`, an Atom feed of the 20 newest dated pages |
| `sitemap` | `true` | Write `sitemap.xml` |

The feed and sitemap need `base_url`. Anything else you add is there for templates as `site.name`.

`build` removes files left over from earlier builds, but only from a folder it created itself. `output` can also
be a folder outside the site, such as `..`; nothing is ever removed there.

### Pages

`content/posts/hello.md` becomes `/posts/hello/`, and `index.md` becomes its folder's own page. A page can start
with TOML between `+++` lines or YAML between `---` lines:

```
+++
title = "Hello"
date = 2026-01-31
tags = ["blood"]
+++
```

| Name | Meaning |
| --- | --- |
| `title`, `date`, `tags`, `description` | As you'd expect. A file name such as `2026-01-31-hello.md` also sets the date |
| `updated` | Used by the feed and sitemap |
| `slug` | The last part of the address, instead of the file's name |
| `weight` | Order within the section: lower comes first, then newer |
| `draft` | Leave the page out of builds |
| `render = false` | Make no page of its own, but keep it in `site.sections` |
| `template` | The template to use |

Any other name works too, as `page.name`. Link to another page by its file, `[hello](hello.md)` or
`[hello](/posts/hello.md)`, and the link will follow it to its address. Everything before `<!-- more -->` is
also available as `page.summary`. HTML inside Markdown is kept.

### Templates

A page uses its `template`, or else the first of these that exists:

- the home page: `index.html`, `page.html`
- `posts/index.md`: `posts/index.html`, `section.html`, `page.html`
- other pages in `posts/`: `posts/page.html`, `page.html`

Two more are optional: `tag.html` makes a page at `/tags/name/` for each tag, and `404.html` makes `/404.html`.

The language is a small part of Jinja's:

```html
{% extends "base.html" %}
{% block main %}
  {% for year in site.sections.posts | group_by("date", 4) %}
  <h2>{{ year.name }}</h2>
    {% for post in year.items %}
    <a href="{{ post.url }}">{{ post.title }}</a> {{ post.date | date("%-d %B") }}
    {% endfor %}
  {% else %}
  Nothing yet.
  {% endfor %}
{% endblock %}
```

- Tags: `if`/`elif`/`else`, `for`/`else`, `set`, `include`, `extends`, `block`, and `{# comments #}`. A tag alone on
  its line leaves no blank line behind; `{%-` and `-%}` also trim the space around them.
- Operators: `+ - * / %`, `~` to join text, `== != < > <= >=`, `in`, `and`, `or`, `not`.
- In a loop: `loop.index`, `loop.index0`, `loop.first`, `loop.last`, `loop.length`.
- Text is escaped as it is printed. A name that doesn't exist is an error; a missing field is empty.

What templates can use:

- `page`: everything in its front matter, plus `content`, `url`, `permalink`, `slug`, `section`, `summary`, `words`,
  `minutes`, `previous` and `next`
- `site`: your settings, plus `pages`, `sections` (by folder) and `tags` (each with `name`, `slug`, `url`, `pages`)
- `data`: `data/papers.toml` is `data.papers`
- `tag`: in `tag.html`

| Filters | |
| --- | --- |
| Text | `upper` `lower` `trim` `replace("a", "b")` `truncate(160)` `slugify` `strip_tags` `date("%-d %B %Y")` |
| HTML | `safe` `escape` `markdown` `inline_markdown` `json` |
| Addresses | `url` (adds the path in `base_url`), `absolute_url` |
| Lists | `length` `first` `last` `join(", ")` `sort("title")` `reverse` `limit(5)` `where("lang", "en")` `group_by("year")` |
| Anything | `default("…")` |

## Not here yet

Splitting long lists over several pages, a table of contents, footnotes, shortcodes, Sass, and image resizing.
Code colouring covers the languages in Blood's `syntax` package: Blood, Rust, Swift, Kotlin, JavaScript and
TypeScript, Python, shell, JSON, C, SQL, YAML, TOML and diffs.

## Work on it

```sh
blood check
blood test
```

| File | What it does |
| --- | --- |
| `site.blood` | Reads a site and works out every file it is made of |
| `template.blood`, `render.blood` | Parse and run templates |
| `markdown.blood` | Markdown, links between pages, code colouring |
| `build.blood`, `serve.blood`, `init.blood` | The commands |
| `value.blood`, `convert.blood`, `text.blood` | Values, data files and front matter, text helpers |

MIT license.
