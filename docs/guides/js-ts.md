# JavaScript/TypeScript API Docs

## Recommended Tools
- TypeDoc for TypeScript (`typedoc`)
- JSDoc for JavaScript (`jsdoc`)
- Storybook or Ladle for React component docs & live examples

## Setup
```bash
# TypeDoc
npm i -D typedoc typedoc-plugin-markdown

# JSDoc
npm i -D jsdoc better-docs

# React components (optional)
npx storybook@latest init
```

## Generating Markdown API Docs (TypeDoc)
Add to `package.json`:
```json
{
  "scripts": {
    "docs:ts": "typedoc --plugin typedoc-plugin-markdown --out docs/api src"
  }
}
```
Annotate public APIs with `export`, `/** JSDoc */` comments, and `@public` if using visibility tags. Run:
```bash
npm run docs:ts
```

## Generating JSDoc (JS)
```bash
npx jsdoc -c jsdoc.json
```
Example `jsdoc.json`:
```json
{
  "source": { "include": ["src"], "includePattern": ".+\\.js(doc|x)?$" },
  "opts": { "destination": "docs/api" },
  "plugins": ["node_modules/better-docs/typescript"]
}
```

## React Component Docs
- Use Storybook stories as living examples (CSF). Co-locate in `src/**/*.stories.@(tsx|jsx)`.
- Optionally extract prop tables with `@storybook/addon-docs`.

## Publishing
- Generate docs into `docs/` and serve via GitHub Pages or your site generator.
