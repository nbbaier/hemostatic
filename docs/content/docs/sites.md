+++
title = "A site's files"
description = "The five folders, the settings file, and where the finished site goes."
group = "Learn"
weight = 2
+++

```
hemostatic.toml    settings
content/           Markdown pages; pictures can sit next to them
templates/         HTML templates
data/              TOML, YAML or JSON, for templates to use
static/            files copied as they are
```

Only `hemostatic.toml` is required, and a page needs a template to be drawn with.

A file in `static/` keeps its path: `static/style.css` becomes `/style.css`. So does anything in `content/` that isn't Markdown.

## Settings

```toml
title = "Spleen"
author = "Ada"
base_url = "https://example.com/spleen"
repo = "https://github.com/ada/spleen"
```

| Name | Default | Meaning |
| --- | --- | --- |
| `title`, `author` | | Used in the feed, and by your templates |
| `base_url` | | The site's address. It can include a path, as above |
| `output` | `"public"` | Where the finished site goes |
| `highlight` | `true` | Mark up code blocks for colouring |
| `feed` | `true` | Write `feed.xml`, an Atom feed of the 20 newest dated pages |
| `sitemap` | `true` | Write `sitemap.xml` |

The feed and sitemap need `base_url`.

Anything else you add is there for templates. The `repo` above is `site.repo`.

## The output folder

`hemo build` removes files left over from earlier builds, but only from a folder it created itself.

`output` can also be a folder outside the site. With the site's sources in `_src/` and `output = ".."`, the pages land next to `_src/`, and nothing there is ever removed.
