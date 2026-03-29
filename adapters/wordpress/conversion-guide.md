# WordPress Adapter: HTML + Tailwind → WordPress Theme

Step-by-step process for converting toolkit components into a WordPress theme.

## CRITICAL: Tailwind Must Be Compiled, Not CDN

Stitch and Antigravity output HTML files that use the Tailwind CDN (`<script src="https://cdn.tailwindcss.com">`). **Do NOT carry this into the WordPress theme.** The CDN approach ships the entire Tailwind engine (~400KB) to every visitor, compiles classes in the browser on each page load, uses non-standard syntax (`<style type="text/tailwindcss">`), has no tree-shaking, and is explicitly warned against by Tailwind's own docs for production use.

Every WordPress theme conversion MUST use a compiled Tailwind build with `tailwind.config.js`. This is non-negotiable.

## CRITICAL: Content Should Be Editable via WordPress

Page templates (`page-services.php`, `page-contact.php`, etc.) should NOT hardcode all content into PHP files. The layout and design structure lives in the template. The content should be editable through WordPress using one of these approaches:

- **Simple approach:** Use `the_content()` for the main content area. Create actual WordPress pages in the admin and assign the template.
- **Better approach:** Use ACF (Advanced Custom Fields) to create structured editable fields (hero headline, service descriptions, testimonial quotes, etc.) that the template pulls with `get_field()`.
- **Initial build:** It's fine to start with static content in templates to get the design right, then refactor to dynamic content as a second step. But the refactor should happen before client handoff.

## Prerequisites

- Node.js 18+ installed
- WordPress installed locally (LocalWP recommended) or on Hostinger
- Claude Code for automated conversion assistance

## Conversion Process

### Step 1: Create Theme Directory with Compiled Tailwind

```bash
# Navigate to your WordPress themes directory
cd wp-content/themes/

# Create the theme folder
mkdir my-client-theme
cd my-client-theme

# Initialize npm and install Tailwind
npm init -y
npm install -D tailwindcss

# Create the Tailwind config
npx tailwindcss init
```

Edit `tailwind.config.js` to scan your PHP template files:

```js
/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    './**/*.php',
    './assets/js/**/*.js',
  ],
  theme: {
    extend: {
      // Paste brand colors, fonts, etc. from the source site here
    },
  },
  plugins: [],
}
```

Create `assets/css/input.css`:

```css
@tailwind base;
@tailwind components;
@tailwind utilities;

/* Paste any custom component classes (@layer components) from the source here */
```

Add build scripts to `package.json`:

```json
"scripts": {
  "dev": "npx tailwindcss -i ./assets/css/input.css -o ./assets/css/output.css --watch",
  "build": "npx tailwindcss -i ./assets/css/input.css -o ./assets/css/output.css --minify"
}
```

### Step 2: Strip CDN References from Source HTML

Before converting HTML to PHP templates, remove these from the source files:
- `<script src="https://cdn.tailwindcss.com"></script>`
- Any `<script>` blocks containing `tailwind.config = { ... }`
- Any `<style type="text/tailwindcss">` blocks (move their contents into `assets/css/input.css` using `@layer components`)

The Tailwind utility classes in the HTML markup stay. Only the CDN engine and inline config get removed.

### Step 3: Convert HTML Components to PHP Templates

This is where Claude Code earns its keep. For each page in your build:

**Header (header.php):**
Take `components/navigation/navbar-01.html` and convert it:
- Replace static text with `<?php bloginfo('name'); ?>`, `<?php wp_nav_menu(); ?>`, etc.
- Add `<?php wp_head(); ?>` before `</head>`
- Add proper `<!DOCTYPE html>` wrapper

**Footer (footer.php):**
Take `components/footers/footer-01.html` and convert it:
- Replace static links with `<?php wp_nav_menu(); ?>` for footer nav
- Add `<?php wp_footer(); ?>` before `</body>`
- Dynamic copyright year is already handled by JS, but WP version: `<?php echo date('Y'); ?>`

**Page Templates:**
For each page type, create a PHP template:
- `front-page.php` — Homepage
- `page-about.php` — About page (or use page template)
- `page-contact.php` — Contact page
- `single.php` — Blog post
- `archive.php` — Blog index
- `page-services.php` — Services page

### Step 4: Template Files to Create

```
front-page.php          → Homepage
page-{slug}.php         → Specific pages (about, contact, services)
page.php                → Generic page fallback
single.php              → Single blog post
archive.php             → Blog listing / category archives
search.php              → Search results
404.php                 → Not found page
header.php              → Site header (included via get_header())
footer.php              → Site footer (included via get_footer())
sidebar.php             → Sidebar (if used)
functions.php           → Theme functions, enqueues, menus, widgets
```

### Step 5: Register Theme Features in functions.php

Essential functions.php additions:

```php
// Theme support
add_theme_support('title-tag');
add_theme_support('post-thumbnails');
add_theme_support('html5', ['search-form', 'comment-form', 'gallery', 'caption']);

// Register navigation menus
register_nav_menus([
    'primary' => 'Primary Navigation',
    'footer'  => 'Footer Navigation',
]);

// Enqueue compiled Tailwind CSS (NOT the CDN)
function theme_enqueue_styles() {
    $css_file = get_template_directory() . '/assets/css/output.css';
    $version = file_exists($css_file) ? filemtime($css_file) : '1.0.0';
    wp_enqueue_style('tailwind', get_template_directory_uri() . '/assets/css/output.css', [], $version);
}
add_action('wp_enqueue_scripts', 'theme_enqueue_styles');

// Enqueue theme JavaScript
function theme_enqueue_scripts() {
    wp_enqueue_script('theme-js', get_template_directory_uri() . '/assets/js/theme.js', [], '1.0.0', true);
}
add_action('wp_enqueue_scripts', 'theme_enqueue_scripts');
```

### Step 6: Build and Test

```bash
# Development (watch mode)
npm run dev

# Production build
npm run build
```

Test every page template in the browser. Check:
- Mobile responsiveness
- Navigation menu functionality
- Form submissions
- Image loading
- Schema markup in page source
- Page speed (Lighthouse)

### Step 7: Deploy to Hostinger

1. Run production build: `npm run build`
2. Zip the theme directory
3. Upload via WordPress Admin → Appearance → Themes → Add New → Upload Theme
4. Activate the theme
5. Configure menus, widgets, and any theme settings

## Common Conversion Patterns

**Static link → WordPress function:**
```html
<!-- Before -->
<a href="/about">About</a>

<!-- After -->
<a href="<?php echo home_url('/about'); ?>">About</a>
```

**Static image → WordPress media:**
```html
<!-- Before -->
<img src="/images/hero.jpg" alt="Hero" />

<!-- After (with featured image) -->
<?php if (has_post_thumbnail()) : ?>
    <?php the_post_thumbnail('full', ['class' => 'w-full h-auto rounded-2xl']); ?>
<?php endif; ?>
```

**Placeholder text → WordPress content:**
```html
<!-- Before -->
<p>{{description}}</p>

<!-- After -->
<?php the_content(); ?>
```

## Claude Code Prompt for Conversion

When using Claude Code to automate conversion, provide this context:

```
Convert this HTML + Tailwind component into a WordPress PHP template.
Use the TailPress theme structure. Keep all Tailwind classes intact.
Replace placeholder content with WordPress template tags.
Follow the template hierarchy. Register any required menus or
widget areas in functions.php.
```
