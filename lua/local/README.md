# Machine-local config (git-ignored)

Everything in `lua/local/` is ignored by git and loaded only if present:

| Path                     | Loaded                                              |
| ------------------------ | --------------------------------------------------- |
| `lua/local/community.lua`| after `community.lua`, before `plugins/` (optional)  |
| `lua/local/plugins/*.lua`| after `plugins/` – can add, override or disable     |
| `lua/local/init.lua`     | after `polish.lua` (plain Lua, optional)            |

Disable a shared plugin: `{ "owner/repo", enabled = false }`.
