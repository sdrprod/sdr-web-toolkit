# Local Service Business Sitemap (Core 30 Structure)

This is a FIXED sitemap template. Every local service business site built from this toolkit should follow this structure. The Core 30 approach builds topical authority by creating interconnected pages that mirror Google Business Profile categories and services.

## Required Pages (Build All of These)

### Foundation Pages
1. **Homepage** — Geo-modified H1, service overview, trust signals, primary CTA
2. **About Page** — Company story, team bios, credentials, E-E-A-T signals
3. **Contact Page** — NAP (Name, Address, Phone), embedded Google Map, contact form, hours
4. **FAQ Page** — 10-20 questions covering services, pricing, process, service area

### Core Service Pages (5-10 pages, one per primary GBP category)
5. **Service Page 1** — [Primary service]
6. **Service Page 2** — [Second service]
7. **Service Page 3** — [Third service]
8. **Service Page 4** — [Fourth service]
9. **Service Page 5** — [Fifth service]

Each service page should include: service description, benefits, process/how it works, pricing guidance, FAQ section (3-5 questions), related services links, CTA, and Service schema markup.

### Sub-Service Pages (5-10 pages, deeper dives on specific offerings)
10-19. One page per specific sub-service within a core service category.

Example for a plumber:
- Core: "Drain Services" → Sub: "Drain Cleaning," "Sewer Line Repair," "Hydro Jetting"
- Core: "Water Heater Services" → Sub: "Tankless Water Heater Installation," "Water Heater Repair"

### Location / Area Pages (5-8 pages)
20-27. One page per neighborhood or nearby city in the service area.

Each location page should include: geo-specific H1, services available in that area, local landmarks or references, Google Map embed centered on that location, testimonials from customers in that area (if available), and internal links to service pages.

### Supporting Pages
28. **Pricing Page** — Transparency signal. Ranges or "starting at" pricing. Builds trust.
29. **Testimonials / Reviews Page** — Aggregated reviews with Review schema markup.
30. **Blog / Resources Hub** — Index page for ongoing content.

### Legal Pages (not counted in Core 30 but required)
- Privacy Policy
- Terms of Service
- Accessibility Statement (recommended)

## Blog Content Strategy

After the Core 30 pages are built, publish blog posts targeting long-tail keywords related to services and locations. Aim for 2-4 posts per month. Each post should link to at least one service page and one location page.

## Internal Linking Rules

- Homepage links to all core service pages
- Each service page links to its sub-service pages
- Each sub-service page links back to its parent service page and to the contact page
- Location pages link to all relevant service pages
- Blog posts link to related service pages and location pages
- Footer contains links to all core service pages

## Schema Markup

See `seo/archetype-schema-map.md` for the full schema implementation guide. At minimum:
- `local-business.json` on every page
- `service.json` on each service page
- `faq-page.json` on FAQ page and service pages with FAQ sections
- `breadcrumb.json` on every page except homepage
