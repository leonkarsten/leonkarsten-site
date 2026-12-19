# leonkarsten.com — handover

Last updated: 2026-12-19. Keep this file current: it is the shared state between
Claude (chat), Claude Code and Leon.

## What it is

Leon's personal "workshop" site: browser tools, retro games, writing (dated posts) and guides
(reference material, shown by last-updated). Deliberately mixed; no single theme.
Nothing personal: interests, facts, instructions, coaching, experiences only.

## Current state

- **Live:** https://leonkarsten.com — deploys on every push to `main` via
  `.github/workflows/deploy.yml` (GitHub Actions → Pages). First deploy 2026-11-01.
- **Repo:** `github.com/leonkarsten/leonkarsten-site`, public, on Leon's personal account
  `leonkarsten` (separate from his business GitHub account; keep it that way).
- **Local:** `C:\Users\leon\Documents\leonkarsten-site`. Node 24.
- **DNS:** registrar and DNS host is domains.co.za (nameservers `ns*.tld-ns.com/.net`).
  Root → GitHub's four A records; `www` → CNAME `leonkarsten.github.io`. No AAAA, no MX.
  Verified correct from public resolvers.
- **HTTPS:** working since 2 Nov 2026: Let's Encrypt certificate for leonkarsten.com (valid to
  31 Jan 2027, GitHub renews it), and http now redirects to https (Enforce HTTPS on).
- **Previous occupant:** the domain served Leon's wife's Wix site. Wix is disconnected and
  cancelled; nothing to migrate.
- **Sankey Studio** is imported at `public/apps/sankey-studio/index.html` (single-file Vite build,
  ~1.5 MB). Source repo: `C:\Users\leon\Documents\sankey-studio`. Since 3 Nov 2026 it draws
  Sankey AND chord diagrams (more charts Excel can't draw are on its `docs/chart-roadmap.md`);
  Leon kept the name. The tool page shows "What you can make" (one card per chart: line,
  analogy, use it when, you get, your sheet), "How to use it" steps and "Coming next", from the
  optional `charts`, `steps` and `coming` fields in `src/content/tools/sankey-studio.json`. That
  chart text is copied from the app's `src/charts.js`: change both together. Since 3 Nov a third chart,
  In & out (daily or weekly snapshots of a list), and the app's Content Security Policy refuses every
  network request (proven 0 of 6 attempts get out with it, 6 of 6 without).
- **Games:** source repo `C:\Users\leon\Documents\leonkarsten-arcade` (local only, no remote
  yet). Style: real 1980–85 raster arcade inside the screen (black, pixel sprites, bitmap font,
  attract mode, top-ten initials), synthwave only on the page around it; rules in that repo's
  `docs/style.md`. Import with `.\scripts\import-arcade.ps1 -Build`. Games, both ported from Leon's
  Qlaim arcade on 2026-11-01: **Lamplight** (`/play/lamplight/`, maze) and **Launch Window**
  (`/play/launch-window/`, word guessing, upright screen with on-screen letter keys) and **Dust Off**
  (`/play/dust-off/`, lunar lander), **Six Cities** (`/play/six-cities/`, missile defence) and **Fence**
  (`/play/fence/`, territory), **Say Again** (`/play/say-again/`, memory) and **Loading Bay**
  (`/play/loading-bay/`, crate puzzle) and **House Call** (`/play/house-call/`, action; egg sacs
  moved to head height because the Qlaim height was unreachable) and **Sorted** (`/play/sorted/`,
  bead puzzle) and **Two Hills** (`/play/two-hills/`, artillery, CPU opponent added) and **No Crossing**
  (`/play/no-crossing/`, light-trail duel, CPU opponent added) and **Last Line** (`/play/last-line/`,
  dots and boxes, CPU opponent added) and **Kings Row** (`/play/kings-row/`, checkers, CPU opponent
  added) and **Wings Level** (`/play/wings-level/`, tilt maze; real tilt needs a phone to test), all twelve
  built overnight 1-2 Nov while Leon slept. **Supply Line** (`/play/supply-line/`, 2 Nov) is the first ORIGINAL
  game, not a Qlaim port: a lane battle (trucks, rifles, rockets, tanks, turrets, two HQs) made after the
  Command & Conquer fan page; same rules and money for both sides, exactly mirrored field, CPU improves by
  playing better each round. Leon has
  seen Lamplight live; neither has been played through on his iPhone yet. Card pictures: each game draws its own 4:3 card (`npm run cards` in the arcade repo
  saves `cards/<slug>.png`); the import copies it to `public/play/<slug>/card.png` and the
  catalogue entry's optional `image` field shows it on `/games/`.
- **Fan page:** `/games/command-and-conquer/` (2 Nov), Red Alert 2 and Renegade: Leon's own words
  on why he plays them, facts checked against sources, where to play them today, linked from the
  Games page. Pictures are original pixel art drawn as SVG from text grids (`src/lib/pixels.ts`,
  `src/components/Pixels.astro`, the arcade's 5x7 font plus `&`); never EA logos, box art,
  screenshots or unit sprites, and the footer says it is unaffiliated. Art pixels stay whole CSS
  pixels at every width (`--px` per breakpoint), checked at 14 widths from 320 to 1280.
  Astro drops a space between text and a link that starts a new line: keep such links on one line.
- **Content:** one draft post and one draft guide, both `draft: true` placeholders.
- **Site polish (19 Dec 2026), merged to `main` and pushed the same day.** Six things a review of the live site found, each checked in the
  preview at 2560, 1280, 500, 480, 393, 375, 360 and 320 wide:
  - **Contact is hidden.** The live About page showed the bracketed placeholder to visitors, and
    the footer linked to it. The section and the footer link are gone until Leon picks a method;
    a comment in `src/pages/about.astro` says how to bring both back.
  - **Home label.** "A personal workshop" was red text, and on a wide screen the ribbon's red band
    sits right under it, so it could not be seen. It is now a navy label with cream text
    (`.hero .eyebrow` in `src/pages/index.astro`), which reads on every band. Other pages' labels
    are unchanged: they sit on plain paper.
  - **Phone menu.** At the desktop gap the five links are wider than a phone, so About dropped to
    its own line on every page. Up to 480 px wide they now share one row, spread edge to edge
    (`src/components/Nav.astro`). At 320 px the words are 13 px apart: no room for a sixth link
    without a rethink.
  - **About, "How it's built".** It said page views were counted; nothing on the site counts
    anything. It now says there are no accounts and no analytics. If a counter is ever added
    (open task 6), change that line in the same commit. The draft post `hello-world.md` still
    says "a simple page count"; fix it if that post is ever published.
  - **Share picture, sitemap, robots.** `Base.astro` now sends `og:image` (`public/og.png`, 1200 x
    630), its size and alt text, `og:site_name` and `twitter:card`. A page can pass its own
    picture with the new `image` prop. `src/pages/sitemap.xml.ts` writes `/sitemap.xml` at build
    time from the collections (43 addresses on 19 Dec; drafts stay out; the tool apps and games
    are in it), with no new package, and `public/robots.txt` points to it. See "Share picture".
  - **Faint text.** `--ink-faint` (dates, tags, captions) went from `#857a6e` (3.6:1 on paper) to
    `#72675b` (4.7:1 on paper, 5.1:1 on cards). The night theme's value already passed. The
    design-thinking guide's figure still has `#857a6e` written into its SVG; left alone.

  Still to do after it goes live: share a link in WhatsApp or another chat app to see the picture
  (apps keep the old preview for a while), and give `https://leonkarsten.com/sitemap.xml` to
  Google Search Console if Leon uses it. Not checked on a real phone.
- **Livia Karsten on About (8 Nov, spacing fixed 14 Nov):** `/about/#livia-karsten` links to
  liviakarsten.com (`rel="me"`) and liviakarsten.co.za; footer links to liviakarsten.com. The two
  inline links sit on one source line with the text before them, per the Astro spacing note above.
  Planned later: hub page at `/projects/livia-karsten/` and a writing series with one guide per
  learning; waiting on Leon's raw timeline.
- **Post LIVE 3 Nov 2026:** `writing/what-happened-to-westwood.md`, linked from the fan page's
  "Play them today" list. Leon: the post must NOT mention the MBA or that it was an assignment
  (it is his own work, his to publish). It began as his 2025 assignment on EA, rewritten for gamers. Every fact was checked against a source,
  with APA 7 in-text citations and a `## References` list (global.css gives it a hanging indent;
  `.prose a` now wraps long URLs, which had pushed phone pages sideways). It corrects three things
  in the original assignment: the 2020 margin was a Swiss tax benefit, not COVID; Ultimate Team
  (2009) came before Mass Effect 3; and Activision was bought, not shut down. No EA images, and no
  cover page or student number. Published on Leon's go; linked from
  the fan page (done).
- **Guide LIVE 14 Nov 2026:** `guides/safe-run.md`. Leon's own SAFE-RUN framework (structure + agility in
  consulting projects), rewritten from his 2025 paper the same way as the EA posts and the design
  thinking guide: plain first person, no mention of the MBA, the assignment or Kinara, APA 7 in-text
  citations and a `## References` list. The client example is anonymised (no name, no sector). It
  corrects the paper in two places: Boyd developed the OODA loop in briefings from 1976, not in the
  1950s; and Chalutz Ben-Gal & Tzafrir found trust raises the *consultant's* commitment, not both
  parties'. Two references still need Leon's eyes: the Olsavsky canvas link (not opened) and Minto
  (2009) (cited for SCR without checking the book). The figure is an inline SVG redrawn from Leon's
  draw.io drawing in the site palette, in stripe order: navy, light teal, mustard, orange, red.
  Published on Leon's go from a cloud session, so his local folder needs a `git pull`; it holds an
  earlier draft copy of the guide, an edited `docs/handover.md` and an unused
  `public/figures/safe-run/safe-run.svg`, all three safe to discard.
- **Post LIVE 15 Nov 2026:** `writing/bukele-future-back.md`, "Future-back thinking, and what I left out
  about Nayib Bukele". Rewritten from Leon's December 2024 case study in the Westwood shape: what he
  argued, what has happened since, what he got wrong or left out, what he would say now. It states
  both the results (homicides, approval) and the costs (state of exception, term limits) with sources
  and gives no verdict of its own; keep that balance in any edit. APA 7, no Wikipedia, no mention of
  the MBA or his employer. The personal action plan from the paper is deliberately NOT on the site
  (it names his employer and private plans). Two inline SVG figures, both Leon's own draw.io drawings
  converted to the site palette (actors diagram; life/politics/murder-rate timeline). Not used: the
  ESCAPED framework figure (course material, not his to publish) and the geopolitical table (stale
  figures). Soft spots Leon was told about: the Obermet/Yamaha labels in the timeline rest on his
  original Wikipedia sourcing; the AS/COA explainer has a year only; the 2025 El Salvador in English
  title was taken from its URL; the Macrotrends retrieval date is assumed; the crime index rankings
  were checked through press coverage; the CRS report is cited from a mirror site. Figure text is
  small at phone width. Published from a cloud session, so Leon's local folder needs a `git pull`.
- **Finance Studio (27 Nov 2026)** is imported at `public/apps/finance-studio/index.html` (single-file
  Vite build, ~355 KB). Source repo: `C:\Users\leon\Documents\finance-studio` (personal identity,
  remote `leonkarsten/finance-studio`, private, Leon creates it; the brief is in that repo's `docs/`).
  Fourteen calculators in three groups (time value of money, stocks and returns, capital budgeting),
  built from Leon's course workbook, which stays on his machine and is in neither repo. Every answer
  shows its working and, on a switch, the Excel formula with the visitor's numbers. Import with
  `.\scripts\import-finance-studio.ps1 -Build`. The tool page shows "What's inside" (one card per
  group), its own Privacy paragraph, a disclaimer line and an APA References section, from the
  optional `modules`, `privacy`, `disclaimer` and `references` fields added to `appSchema`. The module
  names there are copied from the app's `src/modules/index.js`: change both together. The OpenStax
  reference was checked on openstax.org on 27 Nov (Dahlquist & Knight, 2022); the book's licence is
  CC BY-NC-SA 4.0, not CC BY 4.0 as the brief said, which is why the app writes its own explanations
  and reproduces no text from it. A guide, `guides/getting-started-with-finance-studio.md`, is a draft.
  Its logo came the same evening (v1, the ring with three compounding bars) and was replaced on
  28 Nov by v2 (three bars on a purple timeline, no ring: the ring belongs to Sankey Studio). It
  is used in the app header and tab, and `public/icons/finance-studio.svg` + `-32.png` for the tool page,
  all made by the app repo's `npm run brand -- --site <this repo>/public/icons`. The pack's files carry
  C2PA content-credential manifests that name the tool that made them; the brand script drops them
  (and titles, descriptions, PNG text chunks) so nothing published names an AI tool. The site finds
  a tool's icon by its file in `public/icons/` (see "Tool marks" below). Same day, Leon asked for it to
  look like Sankey Studio: its four themes and colours (theme picker in the top bar), the answers in
  a card on the left, a 320px panel on the right with the calculator picker and every input, and on
  a phone the panel first. Two Sankey pairings were too faint for text, so the text there takes a
  deeper blue: noted in the app's `src/palette.js`. Sankey Studio itself still has them (its chosen
  chips are white on `#2a78d6`, 4.42:1).
- **Money Matters (29 Nov 2026)** is imported at `public/apps/money-matters/index.html`, tool page
  `/tools/money-matters/` from `content/tools/money-matters.json`. Finance Studio's everyday
  sibling: home loan and retirement questions in plain words, from the visitor's own numbers. It is
  built in the Finance Studio repo (`npm run build:money`, `dist-money/money.html`) and imported with
  `.\scripts\import-money-matters.ps1 -Build`. The two apps link to each other by relative path
  (`../finance-studio/`, `../money-matters/`), so both must stay under `/apps/`. Money Matters
  never advises (no "you should"); its South African retirement rules (two-pot, living annuity
  2.5% to 17.5%) are cited on the tool page and must be rechecked if the law changes. Its logo
  (v1, 29 Nov: one curve of money across a life, Purple rising and Berry falling) is made by the
  app repo's `npm run brand -- --site <this repo>/public/icons`, which writes both apps' icons. Its
  tab icon `public/icons/money-matters.svg` keeps a `prefers-color-scheme` style that turns it
  white on dark browsers; `money-matters-32.png` is the fallback (white on a purple tile).
- **Statement Studio (4 Dec 2026)** is imported at `public/apps/statement-studio/index.html`, tool
  page `/tools/statement-studio/` from `content/tools/statement-studio.json`. The three financial
  statements, linked, the IFRS 18 way: record a business's events and watch the balance sheet,
  income statement and cash flow statement change together, on one invented company (Copperpot
  Roasters). Source repo `C:\Users\leon\Documents\statement-studio` (its brief is in that repo's
  `docs/`, never in this public repo); import with `.\scripts\import-statement-studio.ps1 -Build`.
  Deliberately separate from Finance Studio; the two cross-link by absolute `/apps/...` paths. Its
  guide, `content/guides/how-the-three-financial-statements-fit-together.md`, is `draft: true`
  until Leon has read it; it carries the tag `statement-studio`, so the tool page lists it as soon as
  it is published (until then the tool page says "No guides yet"). The IFRS 18 points were checked
  on 4 Dec against the IASB's free Effects Analysis (April 2024: categories p. 16, the IAS 7 table
  p. 26, starting points p. 37); the standards' own text is behind an IFRS subscription. An IFRS
  Interpretations Committee agenda decision on classifying income from cash and cash equivalents
  goes to the IASB in December 2026: read it before the guide goes live. Logo by Fable (4 Dec: a
  teal column beside a berry and an orange block over two purple rules); only the icon pair came, so
  `public/icons/statement-studio.svg` + `-32.png` are made by the app repo's
  `npm run brand -- --site <this repo>/public/icons`, which drops the files' C2PA manifests. The
  site finds them by their file. The svg turns its rules white on dark browsers.
- **Gut Check (12 Dec 2026)** is imported at `public/apps/gut-check/index.html`, tool page
  `/tools/gut-check/` from `content/tools/gut-check.json`. A run sheet for Leon's I-TRACE+ method
  (gut feeling → tests → rules): six steps plus Decide and After, a live rules panel, a read-only
  walkthrough of the Copperpot Roasters example, a one-page A4 print, Markdown copy, the sheet in
  the URL hash, and a register in localStorage with export/import and Brier scores. Built in a
  Claude chat session from the brief; source repo `C:\Users\leon\Documents\gut-check` (a git repo
  since 12 Dec, first commit `0490289` as Leon Karsten with the leonkarsten noreply address; no
  remote yet; its brief is that repo's `docs/brief.md`). Import with
  `.\scripts\import-gut-check.ps1 -Build`. Engine: `src/engine.js`, 13 tests in
  `test/engine.test.js` (`npm test`), including the guide's Copperpot decision; if the rules and the
  guide ever disagree, the guide wins. Mark: a gate (teal and orange posts, berry lintel) on a purple
  base rule, drawn by `node scripts/brand.mjs --site <this repo>/public/icons` (there is no
  `npm run brand` entry in that repo). The first copies here came from the chat with a C2PA block
  in them; they were redrawn by the script on 12 Dec and carry no metadata. Its guide,
  `content/guides/i-trace.md` (tag `gut-check`), was read and published by Leon on 12 Dec
  (`draft: false`). The JSON has
  no `references` on purpose: the tool page sets each title in italics, which is wrong APA for
  journal articles; the app's About panel and the guide carry the full list. Leon confirmed both
  settings on 12 Dec: a base rate of 70% or more supports an option, and experience or knowledge of
  2 or less forces hypothesis-only mode (on by default). `docs/gut-check-brief.md` was written into this repo
  by mistake. It was never committed, is git-ignored (`docs/*-brief.md`), and was deleted on 12 Dec
  once the gut-check repo held its newer copy.
- **Tool marks on the site (4 Dec 2026, Leon: "this distinguishes them"):** each tool's mark sits
  beside its name on the Tools page tiles (48px), beside the title on its tool page (56px, 40px on
  a phone), and on a paper tile in the home page's featured band (44px). All come from
  `src/components/ToolMark.astro`, which reads `public/icons/<slug>.svg`: no file, no mark. It
  takes out any `prefers-color-scheme: dark` rule, so a mark never turns white on the cream pages
  (the tab icons keep that rule), and it stops the build if an icon still carries C2PA or names an
  AI tool. The tool page's tab icon is found the same way (the old `TOOL_ICONS` list is gone). A
  new mark's files must never be saved straight into `public/` (published as is, with their C2PA);
  they are cleaned first, as the Studios' brand scripts do.
- **Tools page order and Airbnb's journey (4 Dec 2026, Leon):** the Tools page lists Sankey Studio,
  Statement Studio, Finance Studio, Money Matters, in that order (`ORDER` in
  `src/pages/tools/index.astro`; a tool not in it comes after, by name). Airbnb's journey is NOT a
  tool: "a tool to go with the writing, not really a tool that people can use for everyday
  things". It has no catalogue entry and no tool page; it lives at `/apps/airbnb-journey/` (built in
  this repo, no other source), reached only from the guide *Design thinking, the short version*,
  and its "←" link goes back to that guide.
- **Way back to the site (29 Nov 2026, Leon):** Sankey Studio, Finance Studio and Money Matters start
  their top bar with "← leonkarsten.com" (the arrow alone on a phone), to the tool's own page
  (`/tools/<slug>/`). It shows only when the app is opened from leonkarsten.com (each app's
  `src/site.js` checks the address), so the team's SharePoint copy of Sankey Studio and any copy on
  a computer look as before. Airbnb's journey's "←" goes to its guide (see above).
- **Commit identity (27 Nov 2026):** this repo now commits as `Leon Karsten
  <351024562+leonkarsten@users.noreply.github.com>` (local git config). Before that, 131 commits were
  authored as the business address, because only the global config was set; they stay as they are.
- **Editorial rule added 21 Nov 2026** (see `CLAUDE.md` ground rules): practical, business, lessons and
  interests only; anything too close for comfort stays off. Apply the test there before drafting any
  new post or guide. Do not commit stray drafts from `src/content/` without Leon's say-so.
- **Home page: featured game band, 29 Nov 2026.** Sits directly under the featured tool in
  `src/pages/index.astro` as `<section class="arcade-pick" data-theme="night">`: card picture left,
  copy right (mirror of the tool band), the night stripe as its top border, buttons "Play <name>" and
  "All N games" (N is the games count). Leon chose Sandstorm Express; to feature another game change
  the slug in `featuredGame` at the top of that file. Colours come from the night theme variables,
  none inline. Checked at 1280 and 390 wide.

## Architecture

```
src/
  pages/           index, tools/ (index + [slug] info pages), games/, writing/ (index + [id]),
                   guides/ (index + [id]), about, rss.xml.ts, 404
  layouts/Base.astro          <head>, fonts, grain overlay, Nav, Footer; takes theme + section
  components/      Nav, Footer, Ribbon (hero + worn filter), SectionCard, PageHead, EntryList
  content/
    writing/*.md   title, summary, date, tags, draft
    guides/*.md    title, summary, updated, tags, draft
    tools/*.json   name, slug, summary, app (path under /public), repo?, version?, updated?, tags,
                   steps?, charts?, coming?, modules?, references?, disclaimer?, privacy?
    games/*.json   same schema
  content.config.ts
  styles/global.css           all design tokens; print theme on :root, night on [data-theme='night']
public/
  apps/<slug>/     built tools (the app itself; /tools/<slug>/ is the *about* page)
  play/<slug>/     built games
  CNAME            leonkarsten.com
scripts/import-sankey-studio.ps1   copies sankey-studio/dist/index.html in; -Build rebuilds first
scripts/import-finance-studio.ps1  the same for finance-studio
```

Routes: `/tools/<slug>/` describes a tool, `/apps/<slug>/` runs it. Same split for games
(`/games/` lists, `/play/<slug>/` runs). This split exists because a page and a public file at
the same path collide in Astro.

## Design decisions (settled — don't relitigate without Leon)

- Direction A: warm 70s/80s print retro as the base; the Games section flips to a synthwave
  night theme. "Retro in the accents, modern in the bones."
- Palette from the stripe references: navy `#1b3a5c`, teal `#3c8d9e`, light teal `#7db9c1`,
  cream `#f6e3bb`, peach `#f7c78e`, mustard `#f2c35b`, orange `#f2994a`, red `#e8542f`,
  on paper `#f6ecd8`. Night: purple `#130b30` with cyan/violet/pink/peach/yellow.
- Each section owns a colour: Tools teal, Games orange, Writing red, Guides mustard.
- Type: Righteous (display, headings only) + Inter (everything else). Google Fonts.
- Hero: the seven-band ribbon *is* the hero, full-bleed, text over it. Worn-print texture is an
  SVG filter (flecks + scratches, no displacement). Leon rejected a version with warped edges.
- Paper grain overlay at 9% (5% on night).
- Mockups are on the Claude Design canvas "leonkarsten.com mockups" (two artboards: Home, Games).

## Open tasks, in rough priority

1. ~~HTTPS~~ done 2 Nov (certificate issued, Enforce HTTPS on).
2. **Contact method** on `/about/`. Leon to decide: email alias, form service, or link. The
   section and the footer's Contact link are hidden until then (19 Dec, see "Site polish"); the
   comment in `src/pages/about.astro` says where both go back.
3. **First real post and guide.** Edit the placeholders in `src/content/writing/` and
   `src/content/guides/`, set `draft: false` when Leon approves. The guide should be drafted from
   the Sankey Studio README.
4. **Sankey Studio retro themes** — brief at `sankey-studio/docs/retro-theme-brief.md` (in the
   Sankey repo, not this one). After that ships, rerun `scripts/import-sankey-studio.ps1 -Build`
   here and push.
5. **Games.** Sixteen are live (Supply Line, 2 Nov, is new and untested by Leon); fifteen were (Lamplight, Launch Window, then thirteen built overnight 1-2 Nov).
   Next, for Leon:
   - Play them on his iPhone with sound on; decide on the CRT switch. Nobody has heard the sound.
   - **Wings Level** real tilt can only be checked by a person; the checks cover the d-pad/keys path.
   - **Soft Focus** removed 7 Nov (Leon: it stands out, and is not something an 80s arcade would have). Its source, with the seven sculpted subjects, is at tag `soft-focus-final` in the arcade repo.
   - **Tow Line** added 8 Nov: an original drift-and-shoot game (station, salvage, tow line) in place of the Qlaim cabinet's Rock Field, which copied Asteroids; balance tested in `test-tow.mjs`.
   - **Barnstorm** added 18 Dec: an original vertical shooter (a biplane against air pirates; high or low, four stages, a health bar), the 20th game. Leon chose it from three pitches after asking about 1942; nothing of 1942 is used. Balance tested in the arcade's `test-barnstorm.mjs`. How it FEELS needs Leon's hands; on a phone you drag to fly.
   - **Sandstorm Express** added 8 Nov: an original run-and-gun on the roofs of a desert train, the 19th game (Leon chose it from six pitches). Health bar, reload only by ducking, limited ammunition; balance tested in the arcade's `test-express.mjs`. How it FEELS needs Leon's hands.
   - **Hollow Manor** added 8 Nov: an original haunted-house pinball table, the 17th game. Physics checked by `test-manor.mjs`; how it FEELS needs Leon's hands.
   - **Live cabinets** (7 Nov): a game with `"live": true` in its JSON runs itself on its cabinet on the Games page, through a tube effect, only while on screen and never under reduced motion. every game since 8 Nov; a game needs a `?cabinet` mode first (`cabinetMode()` in the arcade's engine).
   - **Near Miss** added 4 Nov: a road game on the Games page grid. Eight vehicles, each a different skill: motorbike, bus, skateboard, helicopter, go-kart, skates, spaceship, airplane.
   - **Lamplight**'s walker changed on 4 Nov (Leon: too hard once it sees you): always a little slower than the player when hunting, forgets when out of sight, and a thrown lantern (Space or START) makes it flee and lets you banish it. Only lanterns still in hand pay at the door. The light stops at walls. The Qlaim cabinet keeps the old walker.
   - **House Call** has ONE RULE CHANGED from Qlaim: egg sacs hang at head height, because at the
     Qlaim height no spray could reach them (proved in the arcade repo's `test-house.mjs`). The
     Qlaim cabinet still has the bug.
   - **Not ported, deliberately:** Red Doors (Leon's notes: "plays like Elevator Action"), Rock
     Field (Asteroids' exact rock scores 20/50/100, saucer, hyperspace, heartbeat, extra life at
     10,000) and Sky March (Space Invaders' 11x5, 30/20/10, mystery ship, bunkers, four-note
     march). They are recreations of specific games rather than games in a genre; Leon to decide.
   - Two Hills, No Crossing, Last Line and Kings Row gained CPU opponents; the Qlaim two-phone
     mode needs Qlaim's server and was not carried over.
   - The arcade repo (`Documents/leonkarsten-arcade`) has no GitHub remote yet.
   The "How these are made" box links to Writing, which has no build notes yet.
6. Optional: raise DNS TTLs from 600 to 3600 once everything is stable; add a privacy-respecting
   page counter (Plausible or GoatCounter), never Google Analytics. About says "no analytics"
   since 19 Dec: change that line when a counter goes in.
7. **Statement Studio** (4 Dec): Leon to read the draft guide and set `draft: false`; check the IFRS
   Interpretations Committee's December 2026 agenda decision on income from cash and cash
   equivalents first. Later, each with its own plan: the brief's §10 extras (pre-2027 layout,
   print, a second year, Excel download) and phase-2 events.

8. **Gut Check** (12 Dec): guide published and both settings confirmed by Leon; tool and guide LIVE
   12 Dec. In `Documents\gut-check`: `npm install` done, 13/13 tests pass, `git init` with the
   `leonkarsten` identity done (commit `0490289`). Still open: push it to a new private GitHub repo,
   if wanted. Still unchecked in the guide's
   references: the Burke & Miller (1999) DOI, Kent's (1964) page range, the publisher details for
   Klein (1998) and Tetlock & Gardner (2015).

## Share picture

`public/og.png` is a screenshot of `scripts/og-image.html` (the home headline over the ribbon,
still and with clean edges). After changing that file, make the picture again from the repo's
folder in PowerShell, then look at it:

```powershell
& "C:\Program Files\Google\Chrome\Application\chrome.exe" --headless=new --hide-scrollbars --window-size=1200,630 --force-device-scale-factor=1 --virtual-time-budget=8000 --user-data-dir="$env:TEMP\og-profile" --screenshot="$PWD\public\og.png" "file:///$($PWD.Path -replace '\\','/')/scripts/og-image.html"
```

It needs the internet once, for the two fonts. The file in the repo was also squeezed with sharp
(palette PNG, about 67 KB down to 20 KB); that step is optional. Keep text off the ribbon: the
address ran off the last band when it sat bottom right.

## Things that bit us (so they don't again)

- GitHub workflow files can't be written through the remote file bridge; they were delivered as
  `scripts/deploy.yml.txt` and moved by hand. Already in place now.
- `npm ci` fails without `package-lock.json`. It's committed; keep it.
- Windows had the business GitHub account's credentials cached; `cmdkey /delete:git:https://github.com`
  then re-auth as `leonkarsten`.
- domains.co.za's DNS panel was a dead letter while the nameservers pointed at Wix. Always check
  `Resolve-DnsName <domain> -Type NS -Server 8.8.8.8` before editing records.
