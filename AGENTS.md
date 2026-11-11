# AGENTS.md

Instructions for automation agents (Claude Code, Codex) in this repo.

## Repo

- **Name:** `orangeelefant/stadly-ad-assets`
- **Purpose:** Image host for the Städly ads. Meta gets the images through their raw.githubusercontent.com URLs.
- **Operation:** No deploy. GitHub serves the files directly from `main`.

## House rules

- Never rename, move or delete an image. Active ads point to the URL.
- Push directly to `main`. One logical change for each commit.
- Do not put `.env` files, keys or credentials in the repo.
- Put Swedish text on an image with `composite-text.sh`. The image model does not make the text.

## After each change

In the same commit, add one bullet under `## [Unreleased]` in `CHANGELOG.md` and reconcile `TODO.md`.
