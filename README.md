# Jelly Jams — Website

The site for [Jelly Jams](https://github.com/PatrickTCB/JellyJams), built with
[Zola](https://www.getzola.org), a single-binary static site generator.

## Where things live

| What | Where |
| --- | --- |
| All the words on the homepage | `content/_index.md` — plain Markdown, edit in VS Code |
| The look (colors, layout) | `sass/style.scss` |
| Page scaffolding (head, hero, footer) | `templates/index.html` |
| Card & showcase wrappers | `templates/components.html` |
| Privacy policy, robots.txt, images | `static/` — copied to the site verbatim |
| The built site | `dist/` — a build artifact, **never hand-edit** |

`static/privacy.html` is intentionally plain and stays unchanged by the build.

## Workflow

```sh
brew install zola   # once
zola serve          # live-reload preview at http://127.0.0.1:1111
zola build          # regenerate dist/
```

`dist/` is committed to git and the Docker image just copies it into httpd,
so deploying works exactly as before: build, commit, done.

## Adding pages

Drop a Markdown file in `content/` (e.g. `content/blog/2026-12-01-hello.md`
with a `title` in its front matter) and add a `templates/page.html` if the
default doesn't fit. Zola handles routing. A blog or docs section is just a
new folder under `content/`.

The homepage top bar lists every page and section automatically (the
`page_nav` / recursive `page_tree` components in
`templates/components.html`) — new files show up on the next build, no manual
links to maintain. Sections become click-to-open dropdowns.

## Note on Zola 0.23+

This site **requires Zola 0.23 or newer** (Tera v2). Older versions — including
the one in Ubuntu's apt repository — fail to parse the templates with errors
about macros or unexpected tags.

The old "shortcodes" feature was removed in Zola 0.23. This site uses Tera v2
**components** instead: defined in `templates/components.html`, called from
Markdown as `{% <feature title="…"> %} … {% </feature> %}`.