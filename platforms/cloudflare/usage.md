# Cloudflare usage

## Configure a project

- **`wrangler.jsonc`:** `name` must equal the Worker's name, or the build fails.
  `assets.directory` points at the static build.
  A `routes` entry with `custom_domain: true` makes Cloudflare create the DNS record and the certificate.
- **Unknown paths:** `not_found_handling: "404-page"` serves `404.html` with status 404.
  A Worker script can answer the rest itself, such as plain text for an agent.
- **Headers and redirects:** a `_headers` file sets cache and security headers, and a `_redirects` file keeps old addresses working.
  Both go into the build output.
- **Node:** Workers Builds picks the Node version from `.nvmrc`, from `engines` in `package.json`, or from the `NODE_VERSION` build variable.
- **Build variables:** a key the build inlines, such as an analytics key, is a build variable on the trigger.
  A variable set only on the Worker at runtime never reaches a static build.
- **Build token:** one build token can deploy several Workers.
  `cf builds tokens list` shows the ones on the account.

## Deploy

A push to `main` deploys the site: Workers Builds runs the trigger's build and deploy commands in the root directory.
To check a deploy, run `cf builds list --external-script-id <worker-tag>` for its outcome, `cf builds logs get <build-uuid>` for the log, and load the live pages.
A push that built shows a `Workers Builds: <worker>` check on its commit in GitHub (`gh api repos/<owner>/<repo>/commits/<sha>/check-runs`).
When a push shows no such check and `cf builds list` lists no build for it, the Cloudflare GitHub app can't see the repository: give it access, as step 2 of "Set up a new site" says.
`cf workers list` gives each Worker's tag.
To deploy by hand, run `npm run deploy` or `npx wrangler deploy` from a clean `main` checkout, with the keys in the project's `.env.local`.
To roll back, run `npx wrangler rollback`.

## Set up a new site

1. Make the Worker's `name` in `wrangler.jsonc` the name the Worker will have, and deploy it once by hand.
2. Give the Cloudflare GitHub app access to the repository, which needs the account owner: at https://github.com/settings/installations, **Configure** next to **Cloudflare Workers and Pages**, then add the repository under **Repository access**.
   The app sees only the repositories listed there.
   Without this step the connection and the trigger still save and a build started by hand still succeeds, but GitHub never tells Cloudflare about a push, so `main` never deploys.
3. Connect the repository: `cf builds repos connections upsert`, with the GitHub account and repository IDs from `gh api`.
4. Create the production trigger: `cf builds triggers create --body '<json>'`, with the Worker's tag, the repository connection, a build token from `cf builds tokens list`, the build and deploy commands, the branch and the root directory, such as `/site` for a site in a subfolder.
   Copy an existing trigger's shape from `cf builds triggers list`.
5. Set the build variables, which needs the account owner, as [What agents can do](#what-agents-can-do) says.
6. Start the first build: `cf builds create <trigger-uuid> --branch main`, then read its log.
7. Push a commit to `main` and check that it builds by itself: a build in `cf builds list` with the commit's hash, and the `Workers Builds: <worker>` check on the commit.

To find any other command, run `cf cli search "<the task>"`.

## What agents can do

| Task | Agents | Account owner |
|---|---|---|
| Read Workers, triggers, builds and logs | yes | |
| Connect a repository and create or change a trigger | yes | |
| Start, cancel and read builds | yes | |
| Deploy by hand and roll back with `wrangler` | yes | |
| Install the Cloudflare GitHub app | | once per account, in the dashboard |
| Give the Cloudflare GitHub app access to a new repository | | once per repository, in GitHub's settings (step 2 above) |
| Sign in `cf` and `wrangler` on a machine | | once per machine |
| Set or change build variables | blocked: the permission check refuses secret-store writes | in the dashboard, or with `cf builds triggers environment-variables upsert` |
| Anything that costs money, such as buying a domain | | always |

The keys live in each project's `.env.local`, which agents never read.
