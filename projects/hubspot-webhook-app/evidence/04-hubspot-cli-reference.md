# HubSpot CLI reference

Installed 2026-12-19 (CLI 8.21.0) for the Webhooks step: legacy/private apps
are not available on the dummy portal, and webhooks now live in
project-based apps built with the CLI.

## Setup (done)

```
node -v                                  # Node LTS from nodejs.org
npm i -g @hubspot/cli                    # install the CLI globally
npm install -g --allow-scripts=esbuild @hubspot/cli   # if npm blocks esbuild's install script
hs --version                             # check it works
hs account auth                          # sign in (browser) - dummy portal only
```

## Accounts

```
hs account auth        # authenticate an account, writes hubspot.config.yml
hs account list        # accounts configured on this machine
hs account use         # switch the default account
```

`hubspot.config.yml` holds account credentials. Never commit it - it belongs
in .gitignore, same as .env.

## Projects (apps, webhooks, UI extensions)

```
hs project create      # scaffold a new project (interactive prompts)
hs project upload      # upload the project to HubSpot as a new build
hs project deploy      # deploy an uploaded build to the account
hs project dev         # local dev mode for UI extensions
hs project list        # projects in the account
hs project open        # open the project in HubSpot in the browser
```

Typical loop: edit config/code -> `hs project upload` -> `hs project deploy`.

## Notes

- npm "deprecated glob" warnings during install are HubSpot's own
  dependencies, not something to fix.
- Webhook subscriptions are defined in the app's config inside the project;
  the target URL is where HubSpot POSTs the JSON payload when an event fires.
- Practice only against the dummy portal. Check the account before upload/deploy.
