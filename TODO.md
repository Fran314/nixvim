- Maybe restructure the LSP/format config into "per-language" rather than
  "per-plugin"? Meaning:
  ```
  languages/
    rust/
    python/
    ...
  ```
  rather than
  ```
  lsp/
  conform/
  ```
