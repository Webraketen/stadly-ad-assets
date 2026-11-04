# AGENTS.md

Instruktioner för automationsagenter (Claude Code, Codex) i det här repot.

## Repot

- **Namn:** `orangeelefant/stadly-ad-assets`
- **Syfte:** Bildhotell för Städlys annonser. Meta hämtar bilderna via sina raw.githubusercontent.com-URL:er.
- **Drift:** Ingen deploy. Filerna serveras direkt från `main`.

## Husregler

- Byt aldrig namn på, flytta eller ta bort en bild. Aktiva annonser pekar på URL:en.
- Pusha direkt till `main`. En logisk ändring per commit.
- Inga `.env`-filer, nycklar eller inloggningsuppgifter i repot.
- Svensk text i bild sätts med `composite-text.sh`, inte av bildmodellen.

## Efter varje ändring

En punkt under `## [Unreleased]` i `CHANGELOG.md` och avstämd `TODO.md`, i samma commit.
