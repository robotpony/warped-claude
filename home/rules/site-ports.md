# Site dev ports

One fixed port per site's dev server, so previews don't stop each other. A site's preview script MUST use its port here, MUST stop only its own server, and MUST fail with a clear error if something else holds the port. Previews bind to `127.0.0.1` by default; bind wider only when a task needs it.

| Port | Site | Use |
|---|---|---|
| 1313 | not-a-chef | Hugo preview |
| 1314 | w42 | Hugo preview |
| 1315 | space-command | Mocks |
| 1316 | scorekeep | Hugo preview |
| 1317 | brucealderson.ca | Preview |
| 1318 | brucealderson.ca | PDF build (temporary server) |
| 1319 | brucealderson.ca | Mocks |
| 1320 | space-command | Site preview |
| 1321 | job-search-tools | Leads page preview |
| 1322 | frugal-bot | Mocks |
| 1323 | door-games | Example site preview |
| 1324 | frugal-bot | Hugo preview |
| 1325 | warped-claude | Storyboard preview |
| 1326 | storyteller | Hugo preview |

Decided 2026-11-04 by the space-command session, at Bruce's request. To add a site, take the next free port and add it here. hugo-warped uses no ports. fugu-theme has no port of its own: dev runs use Not a Chef's 1313, and its screenshot tool takes a free port from the system.

## Known gaps

- Space Command's Preview feature takes the first free port from 1313 up (`App/Sources/Preview.swift:292` in that repo), so while it runs, it can sit on any idle port listed here. This list can't promise a port is free. Bruce hasn't yet decided whether to move that range.
- scorekeep's preview was seen bound to `0.0.0.0`, against the default above.

## Deploy scripts

Each site keeps its own copy, because the builds differ. When starting or updating one, copy from brucealderson.ca's `tools/deploy.sh`, which first deployed for real on 2026-11-04. Shared command names: `make preview`, `build`, `check`, `dry-run`, `deploy`, `publish`.
