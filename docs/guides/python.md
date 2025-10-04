# Python API Docs

## Recommended Tools
- Sphinx with `autodoc` and `napoleon` (Google/NumPy style)
- MkDocs + `mkdocstrings` for simpler Markdown-first sites

## Sphinx Quickstart
```bash
python -m pip install sphinx sphinx-autobuild sphinx-rtd-theme sphinxcontrib-napoleon
sphinx-quickstart docs -q -p "Project" -a "Author" --sep --ext-autodoc --ext-viewcode
```
In `conf.py` enable Napoleon:
```python
extensions = [
    'sphinx.ext.autodoc',
    'sphinx.ext.napoleon',
    'sphinx.ext.viewcode',
]
napoleon_google_docstring = True
napoleon_numpy_docstring = True
```
Point `autodoc` at your package (e.g., `src/yourpkg`), then generate:
```bash
sphinx-apidoc -o docs/api src/yourpkg
make -C docs html
```

## MkDocs + mkdocstrings
```bash
pip install mkdocs mkdocstrings[python] mkdocs-material
```
`mkdocs.yml`:
```yaml
site_name: Project Docs
plugins:
  - mkdocstrings:
      handlers:
        python:
          options:
            docstring_style: google
            show_source: true
nav:
  - Home: index.md
  - API: api/index.md
```
Then reference your modules in Markdown:
```markdown
::: yourpkg.module
```
