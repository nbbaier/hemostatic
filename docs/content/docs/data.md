+++
title = "Data files"
description = "Keep lists in TOML, YAML or JSON, and let a template draw them."
group = "Learn"
weight = 5
+++

A file in `data/` is available to every template under its name. This is `data/tools.toml`:

```toml
[[tool]]
name = "check"
does = "typechecks the package"

[[tool]]
name = "test"
does = "runs the tests in `*_tests.blood`"
```

A template can use it as `data.tools`:

```html
<dl>
{% for t in data.tools.tool %}
  <dt>blood {{ t.name }}</dt>
  <dd>{{ t.does | inline_markdown }}</dd>
{% endfor %}
</dl>
```

Which gives:

```html
<dl>
  <dt>blood check</dt>
  <dd>typechecks the package</dd>
  <dt>blood test</dt>
  <dd>runs the tests in <code>*_tests.blood</code></dd>
</dl>
```

`inline_markdown` lets a data file use Markdown for part of a line. For whole paragraphs, use `markdown`.
