# Schema-to-Archetype Map

Which JSON-LD schema templates to use for each site archetype.

## Archetype 1: Local Service Business

**Required schemas:**
- `local-business.json` (homepage, every page via site-wide script)
- `service.json` (one per service page)
- `breadcrumb.json` (every page except homepage)

**Recommended schemas:**
- `faq-page.json` (FAQ page, and on service pages with FAQ sections)
- `person.json` (about page, team member pages)

**Optional schemas:**
- `event.json` (if the business hosts events)
- `article.json` (blog posts)

---

## Archetype 2: E-Commerce

**Required schemas:**
- `organization.json` (homepage, site-wide)
- `product.json` (every product detail page)
- `breadcrumb.json` (every page except homepage)

**Recommended schemas:**
- `faq-page.json` (FAQ page, product pages with Q&A)
- `article.json` (buying guides, blog posts)

**Optional schemas:**
- `person.json` (about page, founder story)
- `event.json` (product launches, sales events)

---

## Archetype 3: Landing Page

**Required schemas:**
- `organization.json` (main landing page)

**Recommended schemas:**
- `faq-page.json` (if FAQ section exists on the page)

**Optional schemas:**
- `event.json` (webinar or event registrations)

Landing pages are conversion-focused. Keep schema minimal. Google doesn't need deep structured data on a page designed to capture a lead or drive a single action.

---

## Archetype 4: Content Site (Blog / News / Magazine)

**Required schemas:**
- `organization.json` (homepage, site-wide)
- `article.json` (every article/post page)
- `breadcrumb.json` (every page except homepage)
- `person.json` (author pages)

**Recommended schemas:**
- `faq-page.json` (FAQ-style articles, resource pages)

**Optional schemas:**
- `event.json` (event coverage or announcements)

---

## Archetype 5: General Purpose

**Always include:**
- `organization.json` (homepage, site-wide)
- `breadcrumb.json` (any page deeper than the homepage)

**Then pick based on what pages you build:**

| If you build this page... | Use this schema |
|---------------------------|-----------------|
| Blog posts or articles | `article.json` |
| Team / about with bios | `person.json` |
| FAQ page | `faq-page.json` |
| Event page | `event.json` |
| Product or service showcase | `product.json` or `service.json` |
| Portfolio (no product sales) | No additional schema needed |
| Resume / CV | `person.json` |
| Media kit | `organization.json` (already included) |

---

## Implementation Notes

1. Place schema markup in a `<script type="application/ld+json">` tag in the `<head>` of each page.
2. One script tag per schema type per page. Multiple schemas on the same page are fine.
3. The `local-business.json` schema should appear site-wide for Archetype 1. For other archetypes, `organization.json` fills this role.
4. Always validate with Google's Rich Results Test (https://search.google.com/test/rich-results) after implementation.
5. Replace all `{{placeholder}}` values with actual data during project assembly.
