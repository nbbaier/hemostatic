+++
title = "Get started"
description = "Install hemo, start a site, and see it change as you type."
group = "Learn"
weight = 1
+++

## Install

You need [Blood](https://blood-lang.org/). hemostatic is pinned to Blood 0.0.28, and `blood` offers to download that version if you have another.

```sh
git clone https://github.com/nbbaier/hemostatic
cd hemostatic
./install.sh
```

This compiles `hemo` and puts it in `~/.local/bin`. To put it somewhere else, name the folder: `./install.sh ~/bin`. If your shell can't find `hemo` afterwards, that folder isn't on your `PATH`.

To update, run `git pull` and `./install.sh` again.

## Start a site

```sh
hemo init my-site
hemo serve my-site
```

Open <http://localhost:4000>. You have a home page, one post, and the templates and styles they use.

## Change something

Open `my-site/content/index.md` and edit the text. The page in your browser reloads by itself when you save.

Now add a page. Save this as `my-site/content/posts/second.md`:

```
+++
title = "Second"
date = 2026-02-01
+++

This comes after [the first post](hello.md).
```

It's at `/posts/second/`, and the home page lists it, because the starter's `templates/index.html` lists everything in `posts/`.

## Build it

```sh
hemo build my-site
```

The finished site is in `my-site/public`. Copy that folder to any web host, or [deploy it from GitHub](deploy.md).
