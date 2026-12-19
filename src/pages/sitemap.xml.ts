import { getCollection } from 'astro:content';
import type { APIContext } from 'astro';

// The list of pages a search engine should know about, written at build time
// from the same collections the pages come from, so a new post, guide, tool or
// game is in it without anyone remembering. Drafts stay out, as they stay out
// of the site. robots.txt (public/robots.txt) points here.
export async function GET(context: APIContext) {
  const site = context.site!;

  const tools = await getCollection('tools');
  const games = await getCollection('games');
  const posts = await getCollection('writing', ({ data }) => !data.draft);
  const guides = await getCollection('guides', ({ data }) => !data.draft);

  const pages: { path: string; lastmod?: Date }[] = [
    { path: '/' },
    { path: '/tools/' },
    { path: '/games/' },
    { path: '/writing/' },
    { path: '/guides/' },
    { path: '/about/' },
    { path: '/games/command-and-conquer/' },
    // A tool has a page about it and the app itself; a game has only the game.
    ...tools.flatMap((t) => [
      { path: `/tools/${t.data.slug}/`, lastmod: t.data.updated },
      { path: t.data.app, lastmod: t.data.updated },
    ]),
    ...games.map((g) => ({ path: g.data.app, lastmod: g.data.updated })),
    ...posts.map((p) => ({ path: `/writing/${p.id}/`, lastmod: p.data.date })),
    ...guides.map((g) => ({ path: `/guides/${g.id}/`, lastmod: g.data.updated })),
  ];

  const day = (d: Date) => d.toISOString().slice(0, 10);
  const entries = pages.map(({ path, lastmod }) => {
    const loc = new URL(path, site).href;
    return lastmod
      ? `  <url><loc>${loc}</loc><lastmod>${day(lastmod)}</lastmod></url>`
      : `  <url><loc>${loc}</loc></url>`;
  });

  const body = [
    '<?xml version="1.0" encoding="UTF-8"?>',
    '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">',
    ...entries,
    '</urlset>',
    '',
  ].join('\n');

  return new Response(body, { headers: { 'Content-Type': 'application/xml; charset=utf-8' } });
}
