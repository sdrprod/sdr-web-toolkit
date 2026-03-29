# Content Site Sitemap Guide

This is a FLEXIBLE sitemap for blogs, news sites, magazines, and resource hubs. The structure grows organically as content is published. This guide provides the container system.

## Common Core Pages

- **Homepage** — Featured content, category highlights, latest posts, newsletter signup
- **About Page** — Publication mission, editorial team, E-E-A-T signals
- **Contact Page** — Editorial inquiries, advertising, tips/submissions
- **Editorial Policy / Standards** (recommended for news sites)

## Content Architecture

### Category Hubs

Create a hub page for each major topic area. These serve as landing pages for that category and should include: category description, featured articles, recent articles, subcategory links.

URL structure: `/category-name/`

The number of categories depends on editorial scope. Most content sites work well with 4-8 top-level categories. Too many dilutes topical authority. Too few creates overly broad buckets.

### Article Pages

Individual articles sit under their category:
`/category-name/article-slug/`

Every article page needs: headline (H1), author byline with link to author page, publish date, updated date (if applicable), featured image, body content, related articles, category breadcrumb, social sharing, Article schema markup.

### Author Pages

One page per contributing author: `/authors/author-name/`

Include: author bio, credentials, photo, list of their published articles, social links. This is a direct E-E-A-T signal.

### Archive Pages

- **Date archives**: `/2026/03/` (optional, depends on volume)
- **Tag archives**: `/tag/tag-name/` (use sparingly, only for tags with 5+ articles)
- **Category archives**: Handled by category hub pages

## Supporting Pages

- **Newsletter / Subscribe Page** — If email is part of the growth strategy
- **Advertise / Partner Page** — If the site monetizes through advertising
- **Submit a Tip / Contribute** — If accepting outside contributions

## Content Publishing Cadence

No fixed requirement. Base it on the project:
- Personal blog: 1-2 posts per week
- Niche authority site: 3-5 posts per week
- News site: Daily or multiple times daily

## Internal Linking Rules

- Homepage features recent and high-performing content
- Category hubs link to their best and most recent articles
- Articles link to 2-3 related articles within the same category
- Articles link to relevant category hub pages
- Author pages aggregate that author's work
- Avoid orphan pages (every article must be reachable from at least one hub)

## Schema Markup

See `seo/archetype-schema-map.md`. Key schemas:
- `organization.json` site-wide
- `article.json` on every article page
- `person.json` on author pages
- `breadcrumb.json` on every page except homepage
