# General Purpose Site Assembly Guide

This archetype has NO FIXED SITEMAP. You assemble pages from the component library based on the project brief. Use this guide to pick the right pages and components for any site that doesn't fit the other archetypes.

## Common Core (Almost Every Site Needs These)

Pick from `archetypes/general-purpose/common-core/`:

- **Homepage** — The landing point. Assemble from hero, service/feature cards, testimonials, CTA, and footer components.
- **About** — Company or personal story, team, mission. Use trust components.
- **Contact** — Form, address/phone, map embed.

## Optional Pages (Pick What Fits the Brief)

Pick from `archetypes/general-purpose/optional-pages/`:

| Page | Best For | Key Components |
|------|----------|---------------|
| **Team** | Companies with multiple team members | Person cards, bio sections |
| **Portfolio** | Creative professionals, agencies, photographers | Gallery, lightbox, project cards |
| **Timeline** | Founder stories, company history, milestones | Content blocks, timeline layout |
| **Media Kit** | Brands seeking press coverage, investor outreach | Download links, brand assets, stats |
| **Event** | Event promotion, conference sites, workshops | Event details, registration form, schedule |
| **Resume / CV** | Personal professional sites, job seekers | Skills, experience, education sections |
| **Resources** | Download hubs, tool lists, link collections | Card grid, category filters |
| **Legal Bundle** | Any site (privacy, terms, cookies) | Long-form text content |

## How to Assemble a General Purpose Site

1. Start with the project brief (`config/project-brief-template.md`)
2. Pick your common core pages (homepage, about, contact are almost always needed)
3. Review the optional pages list and select what the brief calls for
4. For each page, choose components from `components/` that fit
5. Select the right schema templates from `seo/archetype-schema-map.md`
6. Apply meta tag patterns from `seo/meta-templates/title-patterns.md`

## Example Combinations

**Freelancer portfolio site:**
Homepage + About + Portfolio + Contact + Resume/CV + Legal Bundle

**Startup investor pitch site:**
Homepage + About (founder story) + Timeline (milestones) + Media Kit + Contact + Legal Bundle

**Event promotion site:**
Homepage + Event (details + schedule) + About (organizers) + Contact + Legal Bundle

**Non-profit awareness site:**
Homepage + About (mission) + Team + Resources + Blog (using content-site archetype components) + Contact + Legal Bundle

## Schema Markup

Start with `organization.json` site-wide and `breadcrumb.json` on interior pages. Add other schemas based on the pages you build. See `seo/archetype-schema-map.md` for the full mapping.
