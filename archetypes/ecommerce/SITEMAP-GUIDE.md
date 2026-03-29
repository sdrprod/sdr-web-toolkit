# E-Commerce Sitemap Guide

This is a FLEXIBLE sitemap. The specific pages depend on the product catalog, number of categories, and business model. Use this guide to plan the structure based on the project brief.

## Common Core Pages (Build for Every E-Commerce Site)

- **Homepage** — Featured products, category highlights, promotions, trust signals
- **About Page** — Brand story, mission, team (if relevant)
- **Contact Page** — Customer service info, form, hours
- **FAQ Page** — Shipping, returns, sizing, payment questions

## Product Architecture (Project-Driven)

### Category Structure (Silo Model)

Organize products into a silo structure where each category is a self-contained hub:

```
/shop/
├── /category-1/
│   ├── /subcategory-1a/
│   │   ├── /product-1/
│   │   └── /product-2/
│   └── /subcategory-1b/
│       ├── /product-3/
│       └── /product-4/
└── /category-2/
    └── /product-5/
```

**Category pages** serve as hub pages with: category description (unique, 150-300 words), product grid, filtering/sorting, internal links to subcategories, breadcrumb navigation.

**Product pages** include: product title, images, description, price, add-to-cart, reviews, related products, breadcrumb. Each gets Product schema markup.

### How Many Categories and Products?

There's no fixed number. Base it on the catalog:
- Small boutique (10-50 products): 3-5 categories, possibly no subcategories
- Mid-size store (50-200 products): 5-10 categories with subcategories
- Large catalog (200+): Full silo with deep subcategory nesting

## Functional Pages

- **Cart Page** — Line items, quantities, subtotal, proceed to checkout
- **Checkout Page** — Shipping, payment, order summary
- **Order Confirmation** — Thank you message, order details, what to expect next
- **Account Pages** (if applicable) — Login, registration, order history, saved addresses

## Trust and Policy Pages

- **Shipping Policy** — Methods, timelines, costs, international availability
- **Returns and Refunds** — Process, timeframes, conditions
- **Privacy Policy** — Required. Cover data collection, cookies, third-party sharing.
- **Terms and Conditions**

## Content Pages (Recommended)

- **Blog / Buying Guides** — Support product categories with informational content
- **Size Guide / Product Care** — Reduce returns, build trust
- **Brand Story / Our Process** — Differentiation for DTC brands

## Internal Linking Rules

- Homepage links to top-level categories
- Category pages link to subcategories and featured products
- Product pages link to related products within the same category
- Blog posts link to relevant product and category pages
- Breadcrumbs on every page

## Schema Markup

See `seo/archetype-schema-map.md`. Key schemas:
- `organization.json` site-wide
- `product.json` on every product page
- `breadcrumb.json` on every page except homepage
- `faq-page.json` on FAQ page
