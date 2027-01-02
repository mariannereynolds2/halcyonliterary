#!/usr/bin/env bash
# Cloudflare Pages build: turns the content edited in /admin into the website.
set -e
# Keep the staged redesign isolated from the production build.
if [ "${CF_PAGES_BRANCH:-}" = "redesign-2027" ]; then
  mkdir -p public
  cp redesign/index.html public/index.html
  mkdir -p public/hero-layout/assets
  cp redesign/hero-layout.html public/hero-layout/index.html
  cp redesign/hero-assets/*.webp public/hero-layout/assets/
  exit 0
fi
pip install --quiet -r requirements.txt || echo "pip install failed, building without optional packages"
HL_OUT=public python3 build.py
HL_OUT=public python3 translate_build.py
