---
name: shazam-cli
description: Use when listing, refreshing, exporting or managing a Shazam history library with shazam-cli.
author: alexgorbatchev
metadata:
  created_on: 2026-10-14 08:50
  last_modified: 2026-12-16 08:30
  status: current
---

Read [commands](references/commands.md) for commands, arguments and output formats, and [setup](references/setup.md) for credentials, browser lookup and cache behavior.

Apple removed desktop Shazam login, so fresh authentication cannot be assumed: use the local cache or an already usable session. Prefer the cache; for query pipelines run `AGENT=1 shazam-cli library list --output query --suffix "Extended Mix"`. To refresh explicitly, supply a session through `SHAZAM_COOKIE` and run `AGENT=1 shazam-cli library list --no-cache`.

Exit 0 is success, 1 a runtime failure, 2 invalid arguments, 130 cancellation. Stdout carries data; stderr carries diagnostics and the single returned error. `cache status` reporting `corrupt` is an observation with exit 0; filesystem access errors fail.

Other commands: `shazam-cli skill install <dir>` installs this skill with Git into `<dir>/shazam-cli` (rejecting an existing one) and prints `installed: <path>`; `shazam-cli completion <shell>` prints a bash, elvish, fish, powershell or zsh script.

## Contributing fixes

When you verify a bug in this tool or a mismatch between this skill and the tool, fix it in
<https://github.com/alexgorbatchev/shazam-cli> with a regression test that fails without the fix, and open a
pull request. Use a minimal sanitized reproduction; keep raw logs, transcripts, credentials, private
endpoints and caller data out of the pull request.
