---
created_on: 2026-10-14 08:50
last_modified: 2026-12-16 08:27
status: current
---

## `shazam-cli`

Root invocation lists library tracks. No positional arguments. All flags below are global and accepted on every command.

| Flag | Short | Type | Default / accepted values |
| --- | --- | --- | --- |
| `--cookie` | `-c` | string | Explicit value, then `SHAZAM_COOKIE`, otherwise browser lookup |
| `--browser` | `-b` | string | Automatic lookup; native registered browser identifier such as `chrome`, `vivaldi`, `firefox` or platform-supported `safari` |
| `--profile` | `-p` | string | `Default`; profile ID, display name, directory name or full path for a selected browser |
| `--output` | `-o` | value (enum) | `table`; `table`, `list`, `csv`, `query` |
| `--suffix` | | string | Empty; appended to each query with one separating space |
| `--no-cache` | | bool | `false`; fetch instead of reading cached tracks |
| `--no-save` | | bool | `false`; keep fetched tracks out of the cache |
| `--version` | | bool | `false`; print strictly the raw version plus newline |
| `--help` | `-h` | bool | `false`; print help and exit |

## `shazam-cli library`

Require a library subcommand. `--help` renders its complete subtree.

## `shazam-cli library list`

Also available as `shazam-cli list`. List tracks using the selected format. `query` prints `Artist - Title` plus the optional suffix. `list` prints `[INDEX] Title - Artist (DATE)`. `csv` prints `Index,Date,Title,Artist,URL` with proper quoting. Human `table` renders a table; agent `table` prints `index`, `date`, `title`, `artist`, `url` key-value records. Missing dates are `N/A`. An empty library emits no track rows.

## `shazam-cli library export <FILE>`

Also available as `shazam-cli export <FILE>`. Require one destination path. A case-insensitive `.json` extension selects a pretty JSON track array; all other extensions select CSV with `Index,Date,Title,Artist,URL,CoverArt,Key`. JSON fields are `key`, `title`, `artist`, optional UTC `timestamp`, `url`, optional `cover_art`. Create destination parents and atomically replace the destination. Print `Exported COUNT tracks to: PATH` on stdout, folding the home prefix to `~` for display.

## `shazam-cli cache`

Require a cache subcommand.

## `shazam-cli cache status`

Read local metadata only. Print `cache: PATH` then `status: empty`, `status: corrupt` with `bytes`, or `status: ready` with `tracks`, `bytes`, `modified` UTC timestamp. Corrupt JSON reports a successful observation; inaccessible files fail.

## `shazam-cli cache clear`

Remove the saved library file and print `cache: PATH` and `status: cleared`. Already absent is successful. No authentication or network request.

## `shazam-cli skill` and `shazam-cli help [COMMAND]...`

`skill` prints the Skills CLI install command and skill URL offline, identically in both modes. `help` renders help for a command path.
