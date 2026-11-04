# CLAUDE.md

Projektkontext för Claude Code-sessioner i det här repot.

## Vad det är

Bildhotell för Städlys annonser i Meta. Ingen webbsida och ingen build.

## Layout

- 20 PNG-filer i roten: `01`-`05` och `b1`-`b5` (omgång 1), `c1`-`c10` (omgång 2). Namnschema `<prefix>-<koncept>.png`.
- `composite-text.sh`: sätter svensk text på de textfria bakgrunderna till `c1`, `c3` och `c6`.

## Kommandon

```bash
./composite-text.sh <mapp med bg-c1.png, bg-c3.png och bg-c6.png>
```

## Klart betyder

1. Nya bilder nås på sin raw-URL efter push.
2. `CHANGELOG.md` uppdaterad under `[Unreleased]`.
3. `TODO.md` avstämd.
4. Committat och pushat till `main`.

Repot renderar inget gränssnitt, så det har ingen `DESIGN.md`.
