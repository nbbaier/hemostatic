+++
title = "What it is"
description = "one command, no runtime to install."
weight = 1
render = false
+++

hemostatic turns a folder of Markdown, data files and templates into a folder of plain HTML that any host can serve. The command is `hemo`.

- **Blood code in colour.** Code blocks in Blood, shell, TOML, JSON and [ten more](/docs/pages.md#code) languages are marked up at build time, with no JavaScript in the page.
- **Data next to prose.** A TOML, YAML or JSON file in `data/` is there for every template to use.
- **Links that hold.** Link to a page by its file name. `hemo check` lists the links inside your site that lead nowhere.
- **A preview that keeps up.** `hemo serve` rebuilds and reloads as you edit, and shows a mistake with its file and line.
- **Quick.** A 2,000-page test site builds in 0.7 seconds from scratch, and in 0.1 seconds when nothing has changed (measured on Linux).
