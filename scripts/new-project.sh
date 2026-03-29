#!/bin/bash

# SDR Web Toolkit — New Project Scaffolding Script
# Usage: ./scripts/new-project.sh <project-name> <archetype>
# Example: ./scripts/new-project.sh acme-plumbing local-service-business

set -e

PROJECT_NAME=$1
ARCHETYPE=$2
TOOLKIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [ -z "$PROJECT_NAME" ] || [ -z "$ARCHETYPE" ]; then
  echo ""
  echo "Usage: ./scripts/new-project.sh <project-name> <archetype>"
  echo ""
  echo "Available archetypes:"
  echo "  local-service-business"
  echo "  ecommerce"
  echo "  landing-page"
  echo "  content-site"
  echo "  general-purpose"
  echo ""
  exit 1
fi

# Validate archetype
if [ ! -d "$TOOLKIT_DIR/archetypes/$ARCHETYPE" ]; then
  echo "Error: Archetype '$ARCHETYPE' not found in archetypes/"
  exit 1
fi

# Create project directory
PROJECT_DIR="$HOME/projects/$PROJECT_NAME"
if [ -d "$PROJECT_DIR" ]; then
  echo "Error: Project directory '$PROJECT_DIR' already exists."
  exit 1
fi

echo "Creating project: $PROJECT_NAME (archetype: $ARCHETYPE)"
echo "Location: $PROJECT_DIR"
echo ""

mkdir -p "$PROJECT_DIR"/{src,dist,pages,assets/{images,fonts},seo}

# Copy core files
cp "$TOOLKIT_DIR/package.json" "$PROJECT_DIR/package.json"
cp "$TOOLKIT_DIR/src/input.css" "$PROJECT_DIR/src/input.css"
cp "$TOOLKIT_DIR/.gitignore" "$PROJECT_DIR/.gitignore"
cp "$TOOLKIT_DIR/CLAUDE.md" "$PROJECT_DIR/CLAUDE.md"

# Copy design tokens
cp -r "$TOOLKIT_DIR/design-tokens" "$PROJECT_DIR/design-tokens"

# Copy archetype guide
cp "$TOOLKIT_DIR/archetypes/$ARCHETYPE/"*.md "$PROJECT_DIR/" 2>/dev/null || true

# Copy relevant schema templates
mkdir -p "$PROJECT_DIR/seo/schema-templates"
cp "$TOOLKIT_DIR/seo/archetype-schema-map.md" "$PROJECT_DIR/seo/"
cp "$TOOLKIT_DIR/seo/meta-templates/"* "$PROJECT_DIR/seo/" 2>/dev/null || true

# Copy all schema templates (select what you need per the archetype map)
cp "$TOOLKIT_DIR/seo/schema-templates/"*.json "$PROJECT_DIR/seo/schema-templates/"

# Copy project brief template
cp "$TOOLKIT_DIR/config/project-brief-template.md" "$PROJECT_DIR/PROJECT-BRIEF.md"

# Update package.json name
if command -v sed &> /dev/null; then
  sed -i "s/\"name\": \"sdr-web-toolkit\"/\"name\": \"$PROJECT_NAME\"/" "$PROJECT_DIR/package.json"
fi

# Initialize git
cd "$PROJECT_DIR"
git init
git add .
git commit -m "feat: scaffold $PROJECT_NAME from sdr-web-toolkit ($ARCHETYPE archetype)"

echo ""
echo "Project '$PROJECT_NAME' created at $PROJECT_DIR"
echo ""
echo "Next steps:"
echo "  1. cd $PROJECT_DIR"
echo "  2. npm install"
echo "  3. Fill out PROJECT-BRIEF.md"
echo "  4. Start building pages from toolkit components"
echo "  5. npm run dev (to watch Tailwind changes)"
echo ""
