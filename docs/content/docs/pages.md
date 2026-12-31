+++
title = "Pages"
description = "Markdown files, the settings at their top, and how files become addresses."
group = "Learn"
weight = 3
+++

## Files and addresses

| File in `content/` | Address |
| --- | --- |
| `index.md` | `/` |
| `about.md` | `/about/` |
| `guide/index.md` | `/guide/` |
| `guide/install.md` | `/guide/install/` |
| `posts/2026-01-31-hello.md` | `/posts/hello/`, dated 31 January 2026 |

The first folder is the page's **section**. Templates list a section with `site.sections.guide`.

## Front matter

A page can start with TOML between `+++` lines, or YAML between `---` lines:

```
+++
title = "Hello"
date = 2026-01-31
tags = ["blood"]
+++
```

| Name | Meaning |
| --- | --- |
| `title`, `date`, `tags`, `description` | As you'd expect |
| `updated` | Used by the feed and sitemap |
| `slug` | The last part of the address, instead of the file's name |
| `weight` | Order within the section: lower comes first, then newer |
| `draft` | Leave the page out of builds. `hemo serve` still shows it |
| `render = false` | Make no page of its own, but keep it in `site.sections` |
| `template` | The template to use |

Any other name works too, as `page.name`. This site gives each page a `group`, which its menu is made from.

## Links

Link to a page by its file, from the page you're in or from the top of `content/`:

```
See [installing](install.md) or [the first post](/posts/2026-01-31-hello.md#why).
```

The link follows the file to its address, including the path in `base_url`. Pictures work the same way: put `diagram.png` next to the page and write `![A diagram](diagram.png)`.

Headings get an `id` made from their text, so `#why` leads to the heading "Why".

## Summaries

Everything before `<!-- more -->` is also available as `page.summary`, for lists of posts.

## HTML

HTML inside Markdown is kept as you wrote it. Only build Markdown you trust.

## Code

Name the language after the opening fence, and the build wraps keywords, strings and so on in classes such as `hl-keyword`. The colours are up to your stylesheet, and the starter site has a set.

```blood
/// Doubles every number.
fn doubled(ns: Vec<i64>) -> Vec<i64> { [n * 2 for n in ns] }
```

Blood, Rust, Swift, Kotlin, JavaScript, TypeScript, Python, shell, JSON, C, SQL, YAML, TOML and diffs are covered. The classes are `hl-` followed by `keyword`, `string`, `comment`, `number`, `type`, `function`, `property`, `constant`, `added`, `removed` or `info`.
