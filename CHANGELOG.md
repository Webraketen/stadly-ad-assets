# Changelog

Alla noterbara ändringar dokumenteras här. Formatet följer löst
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

- README säger att bilderna är egna Städly-annonser i stil med kända kampanjer. Ordet "pastischer" borttaget. Inga bilder eller sökvägar ändrade (2026-11-04).
- README, AGENTS, CLAUDE och TODO städade för publik visning: rätt omgångsnumrering, raw-URL-mönstret, Webraketen-sidfot, inga interna sökvägar eller kampanj-ID. GitHub-beskrivning, hemsida och topics satta. Inga bilder ändrade (2026-11-04).
- `composite-text.sh` tar bakgrundsmappen som argument och skriver bredvid sig själv i stället för hårdkodade sökvägar (2026-09-23).
- Docs: internal text rewritten to ASD-STE100 English.

## 2026-11-02

- TODO.md: rader prövade mot innehållet, mallens platshållare borttagna.

## 2026-08-23

- README.md tillagd. Ingen kod ändrad.

## 2026-08-19

- Omgång 2: tio nya annonser (`c1`-`c10`), briefade på vad omgång 1 visade:
  handgjort och rakt talspråk fungerade bättre än polerade mallar med lånat koncept.
  Sju följer den linjen (Patagonia, Ryanair, Who Gives A Crap, Innocent,
  Tony's Chocolonely, ICA, Systembolaget). Tre testar andra register: Aesop (stram
  minimalism), Duolingo (maskot), Volvo (skandinavisk återhållsamhet).
- Bildmodellen klarar inte å, ä och ö pålitligt. `c1`, `c3` och `c6` genererades som
  textfria bakgrunder och fick copyn pålagd med `composite-text.sh` (ImageMagick,
  Helvetica Neue). Det gäller all svensk copy i bild framöver.

## 2026-08-13

- Lade till `AGENTS.md`, `CLAUDE.md`, `CHANGELOG.md` och `TODO.md`.

## 2026-06-29

- Omgång 1: tio annonser (`01`-`05`, `b1`-`b5`).
