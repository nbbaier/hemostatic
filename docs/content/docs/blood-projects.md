+++
title = "Document a Blood project"
description = "From an empty docs folder to your-project.bloodpkgs.org."
group = "Guides"
weight = 8
+++

This is how the site you're reading is made. Its source is in [`docs/`](https://github.com/nbbaier/hemostatic/tree/main/docs), if you'd rather start from a finished one.

## 1. Start a site in your repository

```sh
cd your-project
hemo init docs
hemo serve docs
```

The site is a folder of its own. It holds no `.blood` files, so `blood check` and `blood build` ignore it.

## 2. Write the pages

Delete `docs/content/posts/`, and put your pages in `docs/content/guide/`. Give each a `weight` for its place in the order:

```
+++
title = "Install"
description = "Add it to your package."
weight = 1
+++

## Add the package

…
```

## 3. Add a menu

Put this in `docs/templates/base.html`, above `<main>`. It lists the guide, and marks the page you're on:

```html
<nav>
  {% for p in site.sections.guide %}
  <a href="{{ p.url }}"{% if p.url == page.url %} aria-current="page"{% endif %}>{{ p.title }}</a>
  {% endfor %}
</nav>
```

In `docs/templates/index.html`, replace `site.sections.posts` with `site.sections.guide`, and the date with `{{ post.description }}`.

`page.previous` and `page.next` are there too, for links at the foot of each page.

## 4. Publish it

Copy the [GitHub Pages workflow](deploy.md#github-pages), and push. Your site is at `you.github.io/your-project`.

## 5. Take a bloodpkgs.org name

[bloodpkgs.org](https://bloodpkgs.org/) gives Blood projects a free subdomain. Its page has the current steps. In short:

1. In your repository's **Settings → Pages**, enter `your-project.bloodpkgs.org` as the custom domain.
2. Run the workflow again, from the **Actions** tab. The site is now at the top of its domain and not in a folder, so its links have to be built again.
3. Add your line to `subdomains.json` and open a pull request.

The site won't open at either address until that pull request is merged.
