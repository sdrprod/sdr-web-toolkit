# Title Tag and Meta Description Patterns

Formulas for generating consistent, SEO-optimized title tags and meta descriptions by archetype and page type.

## Universal Rules

- Title tags: 50-60 characters max (Google truncates beyond ~60)
- Meta descriptions: 150-160 characters max
- Include primary keyword naturally (don't force it)
- Include brand name at the end of titles, separated by a pipe or hyphen
- Write descriptions as a compelling sentence, not a keyword list
- Every page gets a unique title and description

---

## Archetype 1: Local Service Business

### Homepage
**Title:** `[Primary Service] in [City, ST] | [Business Name]`
**Example:** `Plumbing Services in Wheaton, IL | Acme Plumbing`
**Meta:** `[Business Name] provides [primary service] in [City] and surrounding areas. [Trust signal]. Call [phone] for a free estimate.`

### Service Page
**Title:** `[Service Name] in [City, ST] | [Business Name]`
**Example:** `Water Heater Repair in Wheaton, IL | Acme Plumbing`
**Meta:** `Need [service]? [Business Name] offers [brief benefit]. Serving [City] and [nearby areas]. [CTA].`

### Location Page
**Title:** `[Primary Service] in [Neighborhood/City] | [Business Name]`
**Example:** `Emergency Plumber in Glen Ellyn | Acme Plumbing`
**Meta:** `[Business Name] serves [location] with [services]. [Differentiator]. Contact us today.`

### About Page
**Title:** `About [Business Name] | [City] [Industry] Experts`
**Meta:** `Learn about [Business Name], a [credential/experience] [industry] company serving [City, ST]. [Brief differentiator].`

### Blog Post
**Title:** `[Post Title] | [Business Name] Blog`
**Meta:** `[1-2 sentence summary of the post content]. Read more from [Business Name].`

### FAQ Page
**Title:** `[Industry] FAQ | [Business Name] in [City]`
**Meta:** `Common questions about [service/industry] answered by [Business Name]. [Specific FAQ topic teaser].`

---

## Archetype 2: E-Commerce

### Shop Homepage
**Title:** `[Store Name] | [Product Category] | [Tagline or Differentiator]`
**Meta:** `Shop [product category] at [Store Name]. [Differentiator]. Free shipping on orders over $[amount].`

### Category Page
**Title:** `[Category Name] | Shop [Store Name]`
**Meta:** `Browse our collection of [category]. [Number] products available. [Differentiator or promotion].`

### Product Page
**Title:** `[Product Name] | [Brand or Store Name]`
**Meta:** `[Product name] for $[price]. [Key benefit or feature]. [Availability/shipping info]. Shop now at [Store Name].`

---

## Archetype 3: Landing Page

### Lead Gen
**Title:** `[Offer/Headline] | [Business Name]`
**Meta:** `[Value proposition in 1 sentence]. [CTA: Get your free quote / Sign up today / Register now].`

### Event Registration
**Title:** `[Event Name] | [Date] | [Business Name]`
**Meta:** `Join us for [event name] on [date]. [Key benefit of attending]. [CTA: Register now].`

---

## Archetype 4: Content Site

### Homepage
**Title:** `[Site Name] | [Tagline or Topic Area]`
**Meta:** `[Site Name] covers [topics]. [What makes it unique]. Read the latest.`

### Article
**Title:** `[Article Headline] | [Site Name]`
**Meta:** `[1-2 sentence summary]. Published [date] by [author name].`

### Category Hub
**Title:** `[Category Name] Articles | [Site Name]`
**Meta:** `Read our latest articles about [category topic]. [Content promise or differentiator].`

### Author Page
**Title:** `[Author Name] | [Site Name]`
**Meta:** `Articles by [Author Name], [brief credential]. Read their latest work on [topics].`

---

## Archetype 5: General Purpose

Use the patterns from other archetypes that match the page type you're building. For truly unique pages:

### Portfolio
**Title:** `[Person/Company Name] | [Specialty] Portfolio`
**Meta:** `View [name]'s work in [field]. [Number] projects showcased. [CTA].`

### Media Kit
**Title:** `Media Kit | [Business/Person Name]`
**Meta:** `Press resources, logos, and company information for [name]. For media inquiries, contact [email].`

### Resume / CV
**Title:** `[Person Name] | [Job Title / Specialty]`
**Meta:** `[Person name] is a [role] with [X years] experience in [field]. [Key accomplishment or skill].`

---

## Open Graph Defaults

Every page should include these OG tags in the `<head>`:

```html
<meta property="og:title" content="[Same as title tag]" />
<meta property="og:description" content="[Same as meta description]" />
<meta property="og:type" content="website" />
<meta property="og:url" content="[Canonical URL]" />
<meta property="og:image" content="[1200x630 image URL]" />
<meta property="og:site_name" content="[Business Name]" />
<meta name="twitter:card" content="summary_large_image" />
<meta name="twitter:title" content="[Same as title tag]" />
<meta name="twitter:description" content="[Same as meta description]" />
<meta name="twitter:image" content="[1200x630 image URL]" />
```
