# Design System: The Precision Architect

## 1. Overview & Creative North Star
**The Creative North Star: "The Precision Architect"**
Plumbing is often perceived as a "gritty" trade, but at the high-end level, it is a discipline of hidden engineering, fluid dynamics, and surgical precision. This design system treats a plumbing interface like a high-end architectural portfolio.

- **Intentional Asymmetry:** Overlapping image-to-text blocks that mimic the layering of blueprints.
- **Editorial Scale:** Heroic typography that commands authority, paired with technical, high-legibility body copy.
- **Tonal Fluidity:** Soft, layered surfaces to guide the eye, suggesting the flow of water itself.

---

## 2. Colors & Tokens
**Color Mode:** LIGHT

### Core Palette:
- **Primary:** `#022448`
- **Primary Container:** `#1e3a5f` (Custom Color)
- **On Primary Container:** `#8aa4cf`
- **Secondary:** `#516070`
- **Secondary Container (Service Chips):** `#d5e4f8`
- **Tertiary Fixed (Emergency Pulse):** `#ffdbca` 
- **On Tertiary Container (Primary CTA):** `#ff8031` (Vibrant Orange)
- **Surface:** `#f7f9fb`
- **Surface Bright:** `#f7f9fb`
- **Surface Container Lowest (Main Cards):** `#ffffff`
- **Surface Container Low:** `#f2f4f6`
- **Surface Container High (Inset Elements):** `#e6e8ea`
- **Surface Container Highest (Input Fields):** `#e0e3e5`
- **Outline Variant (Ghost Border):** `#c4c6cf`
- **Error:** `#ba1a1a`

### Rules:
- **The "No-Line" Rule:** 1px solid borders are prohibited. Boundaries must be defined through background color shifts.
- **Surface Hierarchy:** `surface_container_lowest` (#ffffff) cards sit on `surface` (#f7f9fb) backgrounds. Use `surface_container_high` (#e6e8ea) for recessed elements like contact forms.
- **Glass & Gradient:** Glassmorphism for floating elements (backdrop-blur 12px-20px). Main CTAs/Hero backgrounds use subtle linear gradients (135-degree, `primary` to `primary_container`).
- **Ghost Border Fallback:** Use `outline-variant` (#c4c6cf) at 20% opacity for accessibility (e.g. inputs). Never 100% opaque.

---

## 3. Typography
- **Headline Font:** Manrope (`display-lg` through `headline-sm`). Tight letter-spacing (-0.02em) on larger headings.
- **Body & Label Font:** Inter (e.g. `body-lg`).
- Maintain high contrast ratio between `display-lg` and `body-md`.

---

## 4. Elevation & Depth
- **Ambient Shadows:** No heavy drop shadows. If floating (e.g. FAB): Blur: 32px-48px, Opacity: 4%-8% of `on-surface`, Spread: -4px.

---

## 5. Components & Spacing
- **Buttons (Primary):** Orange (`#ff8031`), medium rounded corners (`md` / 0.375rem). Subtle inner-glow.
- **Buttons (Secondary):** `#d5e3ff` background, `#001c3b` text.
- **Cards & Lists:** No `<hr>` tags. Use `vertical spacing (3rem)` or background shifts.
- **Inputs:** `#e0e3e5` background with Ghost Border. On focus: border shifts to `#022448` (100%), background `#ffffff`.
- **Spacing:** Use 6rem spacing between sections to let the design breathe.

*Note: Imagery should use a slight "Cool" temperature filter. Avoid literal plumbing icons (use thin-stroke technical SVGs).*
