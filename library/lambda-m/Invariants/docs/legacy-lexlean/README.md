# Legacy LexLean scaffold

These modules are the pre-canonical scaffold that preceded the Prism application
in `src/App.lex.tex`. They are preserved for provenance only and are not part of
the current model: `lexlean.toml` resolves `src/App.lex.tex` as its sole
entrypoint, and `App` carries forward the original `identity`, `acceptance`, and
native-library descriptor into the canonical application surface.

Do not edit these files to change application behavior. Author changes in
`src/App.lex.tex` and refresh `lexlean.lock` through `prism-code lock`.
