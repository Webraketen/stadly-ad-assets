# Städly ad assets

Annonsbilder för [Städly](https://stadly.nu), en städfirma i Göteborg. Meta hämtar bilderna härifrån via deras URL:er när annonserna laddas upp.

Bilderna är egna Städly-annonser i stil med kända varumärkens kampanjer, inte kopior av dem.

Repot innehåller 20 PNG-bilder (1024 × 1024 px) och ett skript. Ingen build.

## Bildernas URL:er

Varje bild nås på `https://raw.githubusercontent.com/orangeelefant/stadly-ad-assets/main/<filnamn>`. Filnamn och sökvägar ändras aldrig, eftersom godkända annonser pekar på dem.

## Namngivning

| Prefix | Serie |
|---|---|
| `01`-`05` | Omgång 1 (juni 2026), i stil med kända kampanjer |
| `b1`-`b5` | Omgång 1 (juni 2026), manifest och absurd humor |
| `c1`-`c10` | Omgång 2 (augusti 2026), en annons per varumärkesreferens |

Namnet efter prefixet är konceptet, till exempel `c4-innocent-hela-grejen.png`. Samma namn används som annonsnamn i Meta, så en annons i rapporterna går att koppla till sin bild.

## composite-text.sh

Bildmodellen stavar inte å, ä och ö pålitligt. `c1`, `c3` och `c6` genererades därför som textfria bakgrunder. Skriptet sätter den svenska texten på dem med ImageMagick och Helvetica Neue:

```bash
./composite-text.sh <mapp med bg-c1.png, bg-c3.png och bg-c6.png>
```

Kräver macOS (systemtypsnitten) och `magick` (ImageMagick 7).

## Innan du tar bort en bild

Kontrollera att ingen aktiv annons pekar på den. En borttagen fil bryter en annons som redan är godkänd och igång.

## Dokumentation

[AGENTS.md](AGENTS.md) · [CLAUDE.md](CLAUDE.md) · [CHANGELOG.md](CHANGELOG.md) · [TODO.md](TODO.md)

---
**Webraketen på GitHub:** [Portfolio](https://github.com/orangeelefant/portfolio) · [Kundcase](https://github.com/orangeelefant/case-studies) · [Blue Pencil](https://github.com/orangeelefant/bluepencil) · [webraketen.se](https://webraketen.se)
