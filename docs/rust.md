# Rust Setup

## Summary

This Neovim config uses:

- `rustaceanvim` for Rust-specific LSP, runnables, testables, and debugging helpers
- `rust-analyzer` for Rust language features
- `conform.nvim` with `rustfmt` for format-on-save
- `nvim-treesitter` for Rust and TOML parsing/highlighting
- `nvim-dap` + `dap-ui` for debugging
- `rustaceanvim` auto-detects the Rust debug adapter, preferring Mason `codelldb`
- `crates.nvim` for `Cargo.toml`
- `bacon` for background re-check/rebuild on save

Important:

- Do not configure `rust_analyzer` separately in `lspconfig`.
- `rustaceanvim` manages the Rust LSP client.

## Daily Use

Rust buffers:

- `K`: hover actions
- `<leader>ra`: Rust code actions
- `<leader>rr`: runnables
- `<leader>rt`: testables
- `<leader>rd`: debuggables
- `<leader>re`: explain Rust error
- `<leader>rm`: expand macro

Debugging:

- `<F5>`: start/continue, or run until next breakpoint
- `<F7>`: step into
- `<F8>`: step over
- `<F9>`: step out
- `<leader>du`: toggle DAP UI
- `<leader>b`: toggle breakpoint
- `<leader>B`: conditional breakpoint

Bacon:

- `<leader>rb`: open `bacon`
- `:RustBacon`: run default bacon job
- `:RustBacon clippy`
- `:RustBacon build`
- `:RustBacon test`

`Cargo.toml`:

- `<leader>cv`: crate versions popup
- `<leader>cf`: crate features popup
- `<leader>cu`: upgrade crate under cursor
- `<leader>ca`: upgrade all crates

## Tips

- Keep `bacon` running in a split for near-instant feedback while editing.
- Prefer `cargo check`/`bacon` for fast feedback and only use full builds when needed.
- `:RustLsp debuggables` is usually the best entry point for Rust debugging.
- `taplo` formats TOML, so `Cargo.toml` also formats on save.
- If crate graphs are needed later, install Graphviz for `dot`.
