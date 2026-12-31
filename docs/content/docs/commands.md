+++
title = "Commands"
description = "init, serve, build and check."
group = "Reference"
weight = 6
+++

Each command takes the site's folder, and uses the current one if you leave it out.

## hemo init

Starts a new site. If any file it would write is already there, it stops and writes nothing.

## hemo serve

Previews the site at <http://localhost:4000>. It rebuilds when a file changes, reloads the page, and writes nothing to disk. A mistake shows up in the browser, with its file and line.

| Option | Meaning |
| --- | --- |
| `-p`, `--port` | Another port |
| `--no-drafts` | Leave out pages marked `draft = true` |

It's for previews on your own machine, not for serving a site to others.

## hemo build

Writes the finished site to the [output folder](sites.md#the-output-folder). Files that haven't changed are left alone.

| Option | Meaning |
| --- | --- |
| `--drafts` | Include pages marked `draft = true` |
| `--base-url` | The site's address, in place of `base_url` in its settings |

## hemo check

Lists links inside the site that lead nowhere, and exits with 1 if there are any. It doesn't look at links to other sites.
