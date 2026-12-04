# Airbnb's journey mark: design brief

**4 December 2026. For the designer of the Sankey Studio, Finance Studio, Money Matters and Statement Studio marks. From Leon Karsten.**

This brief gives facts and measured constraints only. What the mark looks like is yours to decide with Leon.

## Why a mark now

Since 4 December 2026, every tool on leonkarsten.com shows its own mark: beside its name on the Tools page, beside the title on its own page, and in the home page's featured band when it is featured. The marks are how a visitor tells the tools apart at a glance. Airbnb's journey is the only tool without one, so its tile is the plain one on the Tools page.

## What Airbnb's journey is

A free page on leonkarsten.com at `/apps/airbnb-journey/`, with its tool page at `/tools/airbnb-journey/`. It is an innovation case study, not a product of Airbnb's.

- **What it shows:** seventeen years of Airbnb launches on one timeline, from the first guests in 2007 to the 2024 winter release.
- **How it works:** each launch is tagged by the kind of innovation it was (radical, incremental, partnership and so on) and by what triggered it (a human need, a business opportunity, or neither). Filter by type or trigger and the pattern shows: the radical moves are rare and early, and the launches people remember came from responding to a need.
- **How it reads:** each row reads left to right. It shows what happened, what Airbnb did about it, and what came of it.
- **Where it comes from:** a map Leon first drew in draw.io, for design-thinking work. The original is linked from the timeline.
- **Privacy:** it runs in the browser and sends nothing anywhere.

## The family, for reference

| Tool | Mark |
|---|---|
| Sankey Studio | the ring |
| Finance Studio | three bars standing on a timeline |
| Money Matters | one curve of money across a life |
| Statement Studio | a tall column beside two stacked blocks over two rules (the accounting equation) |

All four use the same colours: Purple `#5F2167`, Teal `#35657E`, Berry `#8C1C59` and Orange `#DB864E`, with Ink `#210B24`, in flat colour only. All four sit on `viewBox="13 13 274 274"`, centred on (150, 150). Airbnb's journey is a case study, not a Studio, so how closely it follows the family is for you and Leon to decide.

## Where it is used, measured

| Slot | Size | Background |
|---|---|---|
| Tools page tile, beside the name | **48 × 48 px** | tile `#fbf5e8` |
| Tool page, beside the title | **56 × 56 px** on a computer, **40 × 40 px** on a 375 px phone | page `#f6ecd8` |
| Home page featured band (only if it is ever featured) | **44 × 44 px** on a `#f6ecd8` tile | the tile sits on navy `#1b3a5c` |
| Browser tab, on its app and its tool page | SVG, plus a 32 px PNG | see below |

On the site's pages the mark always shows its **light** colours. If your SVG switches colours with the browser's dark setting (`prefers-color-scheme`), the site removes that rule on its pages and keeps it only in the browser tab.

## Contrast, measured

These are WCAG contrast ratios for the family colours against each background:

| Colour | Tile `#fbf5e8` | Page `#f6ecd8` | White tab `#ffffff` | Light tab `#dee1e6` | Dark tab `#35363a` | Dark bar `#202124` |
|---|---|---|---|---|---|---|
| Purple `#5F2167` | 10.17 | 9.43 | 11.05 | 8.43 | **1.09** | **1.46** |
| Teal `#35657E` | 5.83 | 5.40 | 6.34 | 4.83 | **1.90** | **2.54** |
| Berry `#8C1C59` | 7.97 | 7.38 | 8.66 | 6.60 | **1.39** | **1.86** |
| Orange `#DB864E` | **2.57** | **2.38** | **2.79** | **2.13** | 4.33 | 5.77 |

**Requirement:** the mark's main shape reaches at least **3:1** against the tile and the page. The tab icon's main shape reaches at least **3:1** against all four tab colours. Money Matters and Statement Studio do this with an SVG that turns parts white on a dark browser, but that is one way of several. The mark must also stay recognisable at **16 px** and read clearly at **32 px**.

## Must not

- **Airbnb's brand:** resemble Airbnb's own symbol or logo, use its coral-pink brand colour, or borrow its lettering. The page is an independent case study. Nobody should take it for something Airbnb made, approved or sponsors. Read it as a trademark rule: no look-alike of any kind.
- **Text in the mark:** no letters or numbers inside the mark.
- **AI tools:** name or show any AI tool. Your files may carry embedded content credentials. They are stripped before anything is published, as for Statement Studio, so you do not need to remove them.

## What to deliver

- `airbnb-journey.svg`: the tab icon and the source of truth, on `viewBox="13 13 274 274"` like its siblings. It may switch colours with `prefers-color-scheme`.
- `airbnb-journey-32.png`: the 32 px tab icon.
- A few lines on the idea, and the contrast ratios you measured against the six backgrounds above.

**Do not save the files in the site's `public/` folder.** Everything in it is published as it stands, including the content credentials. Save them anywhere else, for example Downloads, and tell Claude Code. It strips the metadata and writes `public/icons/airbnb-journey.svg` and `-32.png`. The tile, the tool page and the tab then pick the mark up on their own, and it checks the 3:1 rule before anything is published.

## Put to Leon, not decided alone

- Whether it uses the Studios' four colours, or its own palette as a case study.
