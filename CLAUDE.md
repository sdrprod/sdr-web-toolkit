# SDR Web Toolkit — Claude Code Context

## What This Project Is

A reusable, platform-portable component library and build system for creating websites that deploy to WordPress (Hostinger), HighLevel, or standalone hosting (Netlify/Hostinger direct). Built and maintained by SDR Productions LLC.

## Architecture

Three-layer system:

1. **Source of Truth** — Components, design tokens, and archetype templates in this repo
2. **AI-Assisted Build Pipeline** — Stitch (design) → Antigravity or Claude Code (build) → platform adapter (deploy)
3. **Platform Adapters** — Conversion processes for WordPress, HighLevel, and standalone targets

## Tech Stack

- HTML5 + Tailwind CSS (utility-first, no framework dependency for maximum portability)
- Vanilla JavaScript (ES6+) for interactive components
- JSON for design tokens and schema templates
- No React, Vue, or Angular in core components (keeps them portable)

## Coding Conventions

### HTML
- Semantic elements: `<header>`, `<nav>`, `<main>`, `<section>`, `<article>`, `<footer>`
- All components must be fully responsive (mobile-first breakpoints)
- Accessibility: ARIA labels, focus states, proper heading hierarchy, color contrast ≥ 4.5:1
- No inline styles; all styling via Tailwind classes
- Use `data-` attributes for JavaScript hooks, not classes

### Tailwind CSS
- Reference design tokens from `tailwind.config.js` (colors, fonts, spacing)
- Mobile-first: default styles are mobile, use `sm:`, `md:`, `lg:`, `xl:` for larger screens
- Use component-level `@apply` sparingly; prefer utility classes in HTML
- Dark mode: use `dark:` variants where appropriate
- **CRITICAL: Never use the Tailwind CDN (`cdn.tailwindcss.com`) in production or WordPress themes.** Stitch and Antigravity output CDN-based HTML for prototyping. When converting to WordPress or any production deployment, ALWAYS use a compiled build with `tailwind.config.js`. Strip all CDN script tags and inline `<style type="text/tailwindcss">` blocks. Move custom component classes into the input.css file under `@layer components`.

### WordPress Conversion Rules
- Page templates should NOT hardcode all content. Use `the_content()` or ACF custom fields so clients can edit content through the WordPress admin.
- Layout and design structure lives in templates. Words and images come from WordPress.
- Always enqueue compiled CSS via `wp_enqueue_style()`, never link directly in header.php.
- Always enqueue JS via `wp_enqueue_script()` with footer loading enabled.
- Use `get_template_directory_uri()` for all asset paths (images, CSS, JS).

### JavaScript
- Vanilla JS only (no jQuery, no framework dependencies)
- ES6+ syntax: arrow functions, template literals, destructuring, modules
- Progressive enhancement: components must work without JS, JS adds interactivity
- Use `data-` attributes to bind behavior to elements
- Event delegation where possible

### File Naming
- Components: `kebab-case.html` (e.g., `hero-split-01.html`)
- Numbered variants: `-01`, `-02`, etc.
- Schema templates: `kebab-case.json`
- Documentation: `UPPERCASE.md` for primary docs, `kebab-case.md` for guides

### Git Conventions
- Conventional commits: `feat:`, `fix:`, `docs:`, `refactor:`, `style:`, `chore:`
- Branch names: `feat/component-name`, `fix/issue-description`, `docs/topic`
- Keep commits atomic: one component or one logical change per commit

## Site Archetypes

Five archetypes with different sitemap strategies:

1. **Local Service Business** — FIXED sitemap (Core 30 structure). ~30 pages mirroring GBP categories.
2. **E-Commerce** — FLEXIBLE. Common core + project-driven product/category silo.
3. **Landing Page** — MINIMAL. 1-3 pages max. Conversion-focused.
4. **Content Site** — FLEXIBLE. Blog/news/magazine with scalable content architecture.
5. **General Purpose** — NO FIXED SITEMAP. Common core (home, about, contact) + pick from optional pages.

Only Archetype 1 has a prescribed page list. All others are assembled from components based on the project brief.

## Component Structure

Each component HTML file should be self-contained and include:
- A comment block at the top describing the component, its variants, and usage
- Responsive Tailwind classes (mobile-first)
- Placeholder content that clearly indicates what to replace
- JavaScript (if needed) in a `<script>` tag at the bottom of the file
- No external dependencies beyond Tailwind

## Schema Templates

JSON-LD templates in `seo/schema-templates/` use placeholder values wrapped in double curly braces: `{{business_name}}`, `{{phone}}`, etc. These get replaced during project assembly.

## Writing Style Preferences (for documentation and content templates)

- Avoid em dashes; use periods or commas instead
- Write at approximately eighth grade reading level
- Never use phrases like "in today's digital landscape" or "it is crucial to"
- Do not simplify brand names, product names, or service names
- Do not invent facts; if unsure, say so

## Key Files

- `tailwind.config.js` — Shared Tailwind configuration with design tokens
- `design-tokens/` — Color, typography, and spacing definitions
- `components/` — Reusable HTML + Tailwind + JS building blocks
- `archetypes/` — Full page templates organized by site type
- `seo/` — Schema markup templates and meta tag patterns
- `adapters/` — Platform-specific conversion guides and starter files
- `config/` — Project brief template and Claude instructions
- `scripts/` — Build and scaffolding scripts
