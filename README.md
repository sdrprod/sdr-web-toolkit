# SDR Web Toolkit

A platform-portable component library and build system for creating modern, responsive websites that deploy to WordPress, HighLevel, or standalone hosting.

Built and maintained by [SDR Productions LLC](https://sdrproductions.com).

## What This Is

A collection of reusable HTML + Tailwind CSS components, page templates, SEO schema markup, and platform adapters designed for rapid website development. Every component is built to be portable across deployment targets with minimal rework.

## Quick Start

1. Clone the repo
2. Install Tailwind CSS: `npm install`
3. Pick a site archetype from `archetypes/`
4. Assemble pages from `components/`
5. Apply schema markup from `seo/schema-templates/`
6. Use the appropriate adapter from `adapters/` for your target platform
7. Build and deploy

## Site Archetypes

| Archetype | Sitemap Strategy | Best For |
|-----------|-----------------|----------|
| Local Service Business | Fixed (Core 30) | Plumbers, dentists, law firms, contractors |
| E-Commerce | Flexible (silo guidance) | Online stores, product catalogs |
| Landing Page | Minimal (1-3 pages) | Lead gen, event registration, product launches |
| Content Site | Flexible (scalable) | Blogs, news sites, magazines, resource hubs |
| General Purpose | Open (brief-driven) | Portfolios, media kits, resumes, founder stories |

## Tech Stack

- **HTML5** with semantic elements
- **Tailwind CSS** for styling (utility-first, mobile-first)
- **Vanilla JavaScript** for interactivity (no framework dependencies)
- **JSON-LD** schema markup templates
- **JSON** design tokens for consistent theming

## Folder Structure

```
sdr-web-toolkit/
├── CLAUDE.md                   # Context file for Claude Code
├── design-tokens/              # Colors, typography, spacing
├── components/                 # Reusable building blocks
├── archetypes/                 # Full page templates by site type
├── seo/                        # Schema markup and meta templates
├── adapters/                   # WordPress, HighLevel, standalone
├── config/                     # Project brief template, build config
└── scripts/                    # Build and scaffolding scripts
```

## Platform Adapters

- **WordPress** — TailPress-based theme conversion with Tailwind build pipeline
- **HighLevel** — CSS injection workflow and custom code block snippets
- **Standalone** — Direct deploy to Netlify or Hostinger with Tailwind compilation

## AI-Assisted Workflow

This toolkit is designed to work with AI coding tools:

- **Google Stitch** for UI design and visual prototyping
- **Google Antigravity** for autonomous site builds
- **Claude Code** for WordPress conversion, custom functionality, and ongoing development

The `CLAUDE.md` file provides Claude Code with full project context for effective co-pilot development.

## License

MIT License. See [LICENSE](LICENSE) for details.
