# Go API Docs

## Standard Tooling
- `godoc` (built-in), served via `pkg.go.dev`
- `gomarkdoc` to generate Markdown

## Markdown Generation
```bash
go install github.com/princjef/gomarkdoc/cmd/gomarkdoc@latest
# Generate docs for module to docs/api
gomarkdoc --output "docs/api/{{.Path | replace "/" "_"}}.md" ./...
```

## Best Practices
- Document exported identifiers with `// Name ...` comments
- Keep packages small and cohesive
- Provide package-level `doc.go` files with overviews and examples
