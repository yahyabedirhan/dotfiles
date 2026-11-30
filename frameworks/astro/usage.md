# Astro usage

## Set up a site

- **Output:** `output: 'static'` and `build.format: 'file'`, so `/about` is built as `about.html` and every page has its own head.
- **Node:** Astro 7 needs Node 22.23.4 or later.
  Say so in `.nvmrc` or `engines`, which is where the build host reads it: [platforms/cloudflare/usage.md](../../platforms/cloudflare/usage.md) > 'Configure a project'.
- **Keys:** include `VITE_` in `envPrefix`, so build-time keys keep their `VITE_` names.
  The build inlines them.
- **Checks:** run `astro check` before `astro build`, and a script after it that fails the build when a page is missing its content or a heavy client loads eagerly.

## Page changes with ClientRouter

`<ClientRouter />` in the layout fetches the next page and swaps it in place, with a view transition.

- **Links to another site:** the router only handles links on the same origin.
  A link to another subdomain is a normal page load and needs no `data-astro-reload`.
- **Scripts:** a bundled script runs once per full load, not per swap.
  Per-page work goes in `astro:after-swap`, and cleanup in `astro:before-swap`.
- **Pageviews:** send one on the first load and one in `astro:after-swap`, and a pageleave in `astro:before-swap`.
- **State on `<html>`:** a swap copies the new page's `<html>` attributes.
  Copy a value the page changed, such as `data-theme`, onto `e.newDocument` in `astro:before-swap`.
- **Browsers without the View Transition API:** `fallback="animate"` gives them Astro's own animation.

## A live canvas across pages

- `transition:persist="<name>"` keeps one element, and its WebGL context, across swaps.
- The browser's view transition shows still snapshots of both pages while it fades, so a moving canvas freezes and then jumps ahead.
- For a page with a moving background, set `transition:animate="none"` on `<html>`, so the swap is instant, and fade only the new content in with CSS, opacity alone.

## Islands

- `client:only="react"` for a part that needs the browser from the start, such as a WebGL view.
- `client:visible` or `client:media` for parts that can wait.
- `client:load` renders on the server and hydrates at once.

## Prefetch

`prefetch: { defaultStrategy: 'hover' }` loads the next page when the pointer rests on a link.
`prefetchAll: true` covers every in-app link, and `prefetchAll: false` only links marked `data-astro-prefetch`.

## Serving a site under a path

`base: '/<path>'` rewrites links but still writes files at the root of `dist/`.
A host that serves a path from a matching folder needs `outDir: './dist/<path>'` too.
A test build with Astro 7.4.2 on 2026-10-22 confirmed both.
