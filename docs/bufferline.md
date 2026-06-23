# Bufferline Setup

## Summary

This Neovim config uses:

- `bufferline.nvim` to show open buffers as a tab-like bar
- Neovim buffers, not tabpages, for file switching
- `neo-tree` sidebar offsets so the explorer and bufferline do not overlap visually
- LSP diagnostics in the bufferline when a buffer has errors or warnings

Important:

- This is a buffer bar, not Neovim's built-in tabpages.
- Neovim tabpages are still available separately with `:tabnew`, `:tabnext`, and related commands.

## Daily Use

Buffer navigation:

- `<S-h>`: previous buffer
- `<S-l>`: next buffer
- `<leader>bp`: pick a buffer from letters shown in the bufferline
- `<leader>bd`: delete the current buffer
- `<leader>bq`: close the current buffer and jump to another listed buffer when one exists

Related buffer search:

- `<leader><leader>`: open Telescope buffer picker

## Tips

- Use `<S-h>` and `<S-l>` for quick linear movement through open files.
- Use `<leader>bp` once you have many open buffers and want direct jumps.
- `neo-tree` keeps its own left-side space in the bufferline, so the layout should stay readable.
- If you want real workspace-like tabs later, use Neovim tabpages in addition to this buffer bar rather than replacing it.
