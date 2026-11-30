# Cloudflare

A host for static websites.
Each site is a Cloudflare Worker that serves a static build on a custom domain, and Workers Builds builds and deploys it from its repository on every push to `main`.
Agents reach the account through the `cf` CLI, and each repository deploys through `wrangler`.
How a site's build is made is in [frameworks/astro/](../../frameworks/astro/index.md).

- [new-machine.md](new-machine.md) - what a machine needs so agents can reach the account
- [usage.md](usage.md) - how a project is configured and deployed, how a new site is set up, and what only the account owner can do

Docs: https://developers.cloudflare.com/workers/ and https://developers.cloudflare.com/cf/
