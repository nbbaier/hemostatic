+++
title = "Deploy"
description = "GitHub Pages with a workflow you can copy, or any host that serves files."
group = "Guides"
weight = 9
+++

`hemo build` writes plain files, so any web host will do. Set `base_url` to the site's address, build, and upload the output folder.

## GitHub Pages

This workflow builds the site in `docs/` and publishes it on every push to `main`. Save it as `.github/workflows/docs.yml`:

```yaml
name: docs
on:
  push:
    branches: [main]
  workflow_dispatch:
permissions:
  contents: read
  pages: write
  id-token: write
concurrency:
  group: pages
jobs:
  build:
    runs-on: ubuntu-24.04
    env:
      BLOOD_VERSION: 0.0.28 # The version hemostatic is pinned to.
    steps:
      - uses: actions/checkout@v7
      - name: Install Blood
        run: |
          curl -fsSLo "$RUNNER_TEMP/blood.sh" "https://raw.githubusercontent.com/anomalyco/blood/v$BLOOD_VERSION/tools/install/install.sh"
          sh "$RUNNER_TEMP/blood.sh"
          echo "$HOME/.blood/bin" >> "$GITHUB_PATH"
      - name: Install hemo
        run: |
          git clone --depth 1 https://github.com/nbbaier/hemostatic "$RUNNER_TEMP/hemostatic"
          "$RUNNER_TEMP/hemostatic/install.sh" "$RUNNER_TEMP/bin"
          echo "$RUNNER_TEMP/bin" >> "$GITHUB_PATH"
      - uses: actions/configure-pages@v6
        id: pages
      - name: Build the site
        env:
          BASE_URL: ${{ steps.pages.outputs.base_url }}
        run: |
          hemo check docs
          hemo build docs --base-url "${BASE_URL/#http:/https:}"
      - uses: actions/upload-pages-artifact@v5
        with:
          path: docs/public
  deploy:
    needs: build
    runs-on: ubuntu-24.04
    environment:
      name: github-pages
      url: ${{ steps.deploy.outputs.page_url }}
    steps:
      - uses: actions/deploy-pages@v5
        id: deploy
```

Then open your repository's **Settings → Pages**, and under **Source** choose **GitHub Actions**. That's needed once.

`configure-pages` knows the site's address, and `--base-url` passes it on, always as `https`. If you change the domain later, run the workflow again, and every link follows.
