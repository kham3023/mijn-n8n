# De Vrijdagmiddag Automatiek

Een bestelsite voor friet en snacks voor de vrijdagmiddagborrel. Iedereen klikt
z'n snacks aan, de site telt alles bij elkaar op tot één briefje dat je kunt
voorlezen aan de telefoon — en er staat een klok op die afgaat op **vrijdag om
14:00**, drie uur voor de borrel van 17:00.

![De site in het licht](../docs/automatiek-licht.png)

## Openen

Dubbelklik op `index.html`. Verder is er niets nodig: geen build, geen server,
geen internetverbinding (alleen de lettertypes komen van Google Fonts; zonder
internet valt de site netjes terug op systeemletters).

## De klok

De klok telt af naar de eerstvolgende vrijdag 14:00 in Amsterdamse tijd, ook
rond de zomer-/wintertijdomschakeling. Daarna doorloopt hij drie standen:

| Wanneer | Wat je ziet |
| --- | --- |
| tot vrijdag 14:00 | Aftellen. Bestellen kan. |
| om 14:00 | **Alarm** — het bord wordt rood, er klinkt een sirene, de bestelling gaat dicht. |
| 14:00 – 17:00 | "Bellen maar!" met een aftelling naar de borrel. |
| 17:00 – middernacht | "Proost!" |
| daarna | De klok springt naar de vrijdag erna en de lijst begint leeg. |

![Het alarm om 14:00](../docs/automatiek-alarm.png)

Het alarmgeluid staat standaard uit, want browsers laten geen geluid toe voordat
iemand geklikt heeft. Zet het aan met de knop rechtsboven; de keuze wordt
onthouden. Na de deadline kun je met "Toch nog toevoegen" alsnog iets bijzetten.

Andere tijden? Bovenin het script in `index.html`:

```js
const BORREL_DAG   = 5;   // 0 = zondag … 5 = vrijdag
const BORREL_UUR   = 17;  // de borrel begint om 17:00
const UREN_VOORAF  = 3;   // het alarm gaat 3 uur eerder af → 14:00
```

## De menukaart aanpassen

De hele kaart staat als één lijst bovenin het script, onder `MENUKAART`. Elke
regel is `["Naam", prijs, ["merkje", ...]]`, met `vega`, `pittig` of `delen` als
merkje:

```js
{
  groep: "De klassiekers",
  note: "recht uit de muur",
  items: [
    ["Frikandel", 2.60],
    ["Frikandel speciaal", 3.40],
    ["Kaassoufflé", 2.50, ["vega"]],
  ],
},
```

De bestelnummers (nr. 01, nr. 02 …) worden automatisch toegekend op volgorde van
de kaart, en diezelfde nummers komen terug op het telefoonbriefje. Zet je een
snack tussenin, dan verschuiven de nummers — bestellingen van een eerdere week
kunnen dan de verkeerde naam tonen. Pas de kaart dus het liefst aan vóór maandag.

De prijzen zijn richtprijzen; vul de prijzen van jouw snackbar in.

## Waar blijven de bestellingen?

Twee smaken, de site kiest zelf:

- **Los bestand of eigen hosting** — de lijst staat in de browser van diegene die
  hem invult (`localStorage`). Prima als één iemand de bestellingen verzamelt.
- **Als Claude Artifact gepubliceerd** — dan slaat de pagina nieuwe versies van
  zichzelf op, en zien álle collega's op die link dezelfde lijst. Onderaan de
  pagina staat welke van de twee actief is.

## Delen met collega's

```sh
./bouw-artifact.sh          # schrijft dist/borrel.html
```

Dat bestand is `index.html` zonder de `<html>`/`<head>`/`<body>`-omhulling, klaar
om als Claude Artifact gepubliceerd te worden (met de `artifact`-capability, voor
de gedeelde lijst). Wil je liever zelf hosten: `index.html` werkt als los bestand
op iedere statische host — GitHub Pages, Netlify, een map op een interne server.

## Bestanden

| Bestand | Wat het is |
| --- | --- |
| `index.html` | De hele site: opmaak, menukaart en logica in één bestand. |
| `bouw-artifact.sh` | Maakt `dist/borrel.html` voor publicatie als Artifact. |
