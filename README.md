# Info-Flyer: KI-gestützte Kryptoanalyse – Lage und Ziele bis Mitte 2027

> **Nur zur Information – noch nicht reviewed.**
> Der Flyer rechnet Annahmen durch und enthält keine bestätigten Angriffsdaten.

**Autor:** Prof. Dr. Martin Becke, HAW Hamburg – mit Unterstützung von Claude (Anthropic)
**Stichtag:** 6. Dezember 2026

## Aktuelle Fassung (Permalink)

| Format | Permalink (zeigt immer auf das neueste Release) |
|---|---|
| PDF | <https://github.com/scimbe/pqc-info-flyer/releases/latest/download/pqc-info-flyer.pdf> |
| LaTeX | <https://github.com/scimbe/pqc-info-flyer/releases/latest/download/pqc-info-flyer.tex> |

Ältere Fassungen stehen unter [Releases](https://github.com/scimbe/pqc-info-flyer/releases).

## Ziel des Flyers

Alle wesentlichen Punkte stehen auf **einer DIN-A4-Seite** (Seite 1). Seite 2 erklärt für
fachnahe Leser, was die Lage für **Vertraulichkeit, Integrität und Identität** bedeutet. Seite 3
fasst die **Konsequenzen** als Maßnahmenliste zusammen, Seite 4 enthält nur die wesentlichen
Quellen. Der Build prüft dieses Ziel automatisch: Läuft eine Seite über, entstehen mehr als vier
Seiten und der Build schlägt fehl. Gekürzt wird der Text, nicht die Schrift (11 pt).

## Inhalt in Kürze

- **Sachstand:** OpenAI und Anthropic melden Schwächen in der Mathematik einiger verbreiteter
  Verfahren (Statement vom 5.12.2026). Zum Stichtag ist kein Angriffsverfahren veröffentlicht,
  kein Algorithmus offiziell benannt und der Rechenaufwand unbekannt.
- **Annahmen:** Szenario A (Verfahren morgen öffentlich und mit üblichen Mitteln berechenbar) und
  Szenario B (nur mit sehr großen Rechenressourcen berechenbar).
- **Drei Punkte:** (1) Schlüsselaustausch, (2) exponierte Systeme, (3) Signaturen,
  jeweils mit Befund und Ziel für Mitte 2027.
- **Schutzziele (Seite 2):** Rückwirkend trifft es nur die Vertraulichkeit; Integrität und
  Identität fallen erst mit praktikablen Fälschungen, dann aber umfassend. Die Identität ist die
  Voraussetzung der beiden anderen Ziele.
- **Konsequenzen (Seite 3):** Inventar und Zuständigkeit, Umstellung hybrid statt rein mit
  Krypto-Agilität, Legacy-Systeme ersetzen oder befristet kapseln, Altdaten umschlüsseln und alte
  Schlüssel vernichten, Geheimnisse rotieren, Vertrauensanker vorziehen, Beweiskraft von Archiven
  erhalten, Beschaffung und Lieferkette, Notfallplan für Szenario A.

## Aufbau des Repositorys

| Datei | Zweck |
|---|---|
| `pqc-info-flyer.md` | Inhalt des Flyers (Markdown, einzige inhaltliche Quelle) |
| `QUELLEN.md` | Vollständige Quellenliste mit Einordnung |
| `tex/flyer-template.tex` | Pandoc-Vorlage: Layout, DIN A4, 11 pt |
| `tex/seitenumbruch.lua` | Macht aus `<!-- neue-seite -->` im Markdown einen Seitenumbruch |
| `build.sh` | Markdown → LaTeX → PDF, prüft 4 Seiten im Format DIN A4 |
| `.github/workflows/build.yml` | Baut bei jedem Push auf `main` und veröffentlicht ein Release |

## Prozess

1. Änderungen erfolgen ausschließlich in `pqc-info-flyer.md` (Inhalt) oder unter `tex/` (Layout).
   Seitenumbrüche werden im Markdown mit `<!-- neue-seite -->` gesetzt (auf GitHub unsichtbar).
2. Ein Push auf `main` startet den Workflow: Pandoc erzeugt `pqc-info-flyer.tex`, pdflatex das PDF.
3. `build.sh` prüft das Seitenziel. Bei Erfolg entsteht ein Release mit festen Dateinamen;
   der Permalink oben zeigt danach auf diese Fassung.

## Lokal bauen

Benötigt werden `pandoc`, `pdflatex` (TeX Live, für deutsche Silbentrennung mit
`texlive-lang-german`) und `pdfinfo` (`poppler-utils`).

```sh
./build.sh
```

Ergebnis: `build/pqc-info-flyer.pdf` und `build/pqc-info-flyer.tex`.

## Redaktionelle Grundsätze

- Fakten zum Stichtag werden belegt; Annahmen und Indizien sind als solche gekennzeichnet.
- Beiträge aus Mailinglisten (z. B. IETF) gelten als Fachdiskussion, nicht als Publikation.
- Zitate bleiben kurz; sonst wird paraphrasiert.

## Lizenz

Noch nicht festgelegt.
