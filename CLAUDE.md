# CLAUDE.md

Context for Claude Code sessions in this repo.

## What this is

An image host for the Städly ads in Meta. It has no web page and no build.

## Layout

- 20 PNG files in the root: `01` to `05` and `b1` to `b5` (batch 1), `c1` to `c10` (batch 2). The name scheme is `<prefix>-<koncept>.png`.
- `composite-text.sh`: puts Swedish text on the text-free backgrounds of `c1`, `c3` and `c6`.

## Commands

```bash
./composite-text.sh <mapp med bg-c1.png, bg-c3.png och bg-c6.png>
```

## Done means

1. New images are reachable at their raw URL after the push.
2. `CHANGELOG.md` is updated under `[Unreleased]`.
3. `TODO.md` is reconciled.
4. The commit is pushed to `main`.

The repo renders no UI, so it has no `DESIGN.md`.
