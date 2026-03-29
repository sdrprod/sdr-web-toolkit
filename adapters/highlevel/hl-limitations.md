# HighLevel Adapter: Working Within HL's Builder

HighLevel's website and funnel builder is visual-first. It does not accept raw HTML templates. This guide covers what HL can and can't do, and the best strategies for using toolkit components inside HL.

## What HighLevel CAN Do

- Drag-and-drop page building with pre-built elements (text, images, buttons, forms, video)
- Custom CSS injection (global and per-element)
- Custom code blocks (HTML + JS snippets embedded in the page)
- Built-in forms with CRM integration
- Calendar/booking embeds
- Payment integration (Stripe)
- Pop-ups and sticky bars
- Mobile-responsive editing (separate mobile view)
- Blog functionality (basic)
- Membership site pages

## What HighLevel CANNOT Do

- Accept a full HTML template as a page import
- Use Tailwind's build pipeline natively (no PostCSS, no purging)
- Support custom PHP or server-side logic
- Provide full CSS framework support (you inject compiled CSS, not utility classes)
- Match the design flexibility of a custom-coded site
- Offer fine-grained responsive control (mobile view is a separate editor, not breakpoint-based)

## Strategy: Using Toolkit Components in HighLevel

### Approach 1: CSS Injection (Recommended for Styling)

1. Build your site with the toolkit in Stitch/Antigravity to get the final design
2. Compile your Tailwind CSS: `npm run build` (outputs `dist/output.css`)
3. In HighLevel: Settings → Custom CSS → paste the compiled CSS
4. Rebuild the page layout in HL's drag-and-drop builder, applying your custom CSS classes to elements

This gives you consistent colors, typography, spacing, and component styles. The layout structure comes from HL's builder.

### Approach 2: Custom Code Blocks (For Interactive Components)

For components that require custom HTML + JS (carousels, animated counters, custom forms), use HL's Custom Code element:

1. Copy the component HTML from the toolkit
2. Paste it into a Custom Code block in HL
3. Include the component's JavaScript in the same block
4. Remove Tailwind utility classes and replace with inline styles or your injected custom CSS classes

Custom Code blocks render as-is inside the HL page. They work well for:
- Testimonial carousels
- Animated statistics counters
- Custom contact forms (if you need more control than HL's built-in forms)
- Embedded maps with custom styling
- FAQ accordions

### Approach 3: Design Reference (For Full Page Layout)

Use the Stitch/Antigravity output as a visual reference:

1. Open the standalone site in one browser tab
2. Open HL's builder in another tab
3. Recreate the layout section by section using HL's native elements
4. Match colors, fonts, and spacing using your design tokens

This is the most manual approach but produces pages that are fully native to HL. The client can edit everything through HL's interface.

## Pre-Built HighLevel Code Snippets

Store reusable HL code snippets in `adapters/highlevel/code-blocks/`. Each file should be a self-contained HTML + CSS + JS block that can be pasted directly into an HL Custom Code element.

### Available Snippets

(Create these as you build HL sites and encounter repeat patterns)

- `faq-accordion.html` — Expandable FAQ section
- `stats-counter.html` — Animated number counter
- `testimonial-slider.html` — Simple testimonial carousel
- `google-map-styled.html` — Custom-styled Google Map embed
- `back-to-top.html` — Scroll-to-top button

## Limitations to Communicate to Clients

If a client's site is being built in HighLevel, set expectations:

1. **Design limitations exist.** HL is powerful for funnels and CRM integration, but it's not a full custom web platform. Some design details from mockups may need to be simplified.

2. **Mobile editing is separate.** Changes made in the desktop view don't always translate perfectly to mobile. Mobile layout needs its own review pass.

3. **Blog is basic.** HL's blog feature works for simple posts but lacks the depth of WordPress (no categories, limited SEO controls, no custom post types).

4. **Page speed varies.** HL loads its own framework on every page. Custom code blocks add weight. Expect Lighthouse scores in the 60-80 range, not 90+.

5. **You're on HL's infrastructure.** Uptime, speed, and CDN are controlled by HighLevel. No option to host on your own server.
