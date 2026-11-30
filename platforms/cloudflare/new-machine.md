# Cloudflare on a new machine

Agents use two CLIs, and each keeps its own sign-in.

| CLI | What it is for | Where it comes from |
|---|---|---|
| `cf` | the account: Workers, Workers Builds, zones, DNS and the rest of the Cloudflare API | installed globally by the machine setup |
| `wrangler` | one project: its build, `wrangler deploy` and rollbacks | each project's own `devDependencies` |

`cf` is in beta.
It covers more than 2,900 API operations and prints JSON by default.

## Steps

1. Install `cf`: the machine setup runs `npm install --global cf` on the local machine.
2. Sign in to `cf`: `cf auth login`.
   It opens the browser to approve the request.
   Only the account owner can do this step.
3. Sign in to `wrangler`, for deploys by hand: `npx wrangler login`, from any project that has it.
   Only the account owner can do this step.
4. Check both: `cf auth whoami` and `npx wrangler whoami`.

On a remote machine, `cf auth login --no-browser` prints a link to approve from another device.

## Verification

- 2026-10-23, on macOS: `cf` 1.0.0-beta.20 signed in with OAuth.
  It read the Workers and their build triggers, connected a repository, created a trigger and started a build.
