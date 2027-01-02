# AGENTS.md

## Project overview
Personal Homebrew tap for maxgfr's CLI tools. Each formula distributes pre-compiled
binaries or shell scripts from their respective GitHub repos.

## RULE: docs stay in sync — every time

Every formula change (add, rename, remove, or new pattern) MUST update, in the
same commit:
- `README.md` — the formula's entry (link, description, notes, install + usage example)
- this `AGENTS.md` — the cron table and, if relevant, the Patterns section

No exceptions. `codeindex` was added (v2.0.1) without its README entry and
without updating this file — that gap is exactly what this rule prevents.

## RULE: one description, one format

Each formula has exactly one description, and it is the same string everywhere:
- `desc` in `Formula/<name>.rb`
- the `desc` of the formula heredoc in `.github/workflows/update-<name>.yml`, when
  the workflow regenerates the formula (otherwise the next release reverts it)
- the line under the formula's heading in `README.md`

Format:
- Start with a capitalized verb in the imperative (`Download`, `Sync`, `Drive`),
  never with an article, the formula name, or `CLI`/`Tool`
- 80 characters at most (Homebrew's limit), one clause, no trailing period
- Say what the tool does: no slogans, questions or claims (`instantly`, `universal`)
- Plain punctuation: commas only as separators, no `—`, ` - `, `:` or `&`; no
  serial comma; parentheses only for a short qualifier

The README entry is, in this order: heading linking to the source repo, the
description, optional `**Web app:**` and `**Note:**` lines, then one `bash` block
with `brew install` and usage. A note holds only what the user needs at install
time (name conflict, separate server, step to re-run after upgrading, platform
limit); feature lists belong in the source repo's README.

Run `brew style Formula/<name>.rb` after any description change.

## How to add a new formula

### 1. Create the GitHub Actions workflow

Create `.github/workflows/update-<name>.yml` with:
- Cron schedule (pick a free UTC hour slot, check existing workflows)
- `workflow_dispatch` for manual trigger
- Steps: get latest release, download binaries, calculate SHA256, check if update needed, update formula, commit & push
- Download with `curl -fL`, never `curl -L`: a release can exist minutes or hours before its
  files, and without `-f` the checksum of the "Not Found" page ends up in the formula
- Use `GHTOKEN` secret for GitHub API calls
- Use `GITHUB_TOKEN` for git push
- Pin every action to a full commit SHA with its version as a comment, copied from
  an existing workflow: `uses: actions/checkout@11d5960a326750d5838078e36cf38b85af677262 # v4.4.0`.
  Never reference a mutable tag such as `@v4`; Dependabot keeps the pins current

### 2. Create the Formula

Create `Formula/<name>.rb` with:
- `desc`, `homepage`, `version`, `license`
- Platform-specific blocks: `on_macos` (arm/intel), `on_linux` (arm/intel)
- Each block has `url` pointing to release binary and `sha256` checksum
- `install` method: find binary, chmod, `bin.install`
- `test` block: verify `--version` or `--help`

### 3. Update README.md and AGENTS.md (mandatory, same commit)

Add the new formula entry to README.md under its category, in alphabetical
order, following the format in "RULE: one description, one format". If no
category fits, add one and list it in the README's Contents.

Then update this AGENTS.md: add the formula to the cron table (or to the
"manually updated" list if it has no workflow) and to Patterns if it
introduces a new one.

## Patterns

### Binary formulas (binance-historical, rshc, llm-models, codexify, scopelet, secretgate, troupe, veil, pdfvault, pixvault, aparte, nuee, obscura, hush, termrevive, verbatim, otpx, nubes, webslm, pqbox, harn)
- Download pre-compiled binaries per platform from GitHub Releases
- Platform detection: `on_macos do / on_arm do`, `on_intel do`, `on_linux do`

### Source/script formulas (git-recap, snatch, subtool, swarmdeck, leboncoin-cdp, etc.)
- Download source tarball from GitHub Releases
- Install scripts directly with `bin.install`

### uv-environment formulas (copyable-pdf, crible)
- Download the source tarball and `depends_on "uv"`; uv builds the Python
  environment under `var/<name>` (not each user's cache), in `post_install_steps`
  with `network_access: true`, and the command builds it on first run if that
  could not happen
- No `resource` blocks: wheels of the scientific stack (DuckDB, pyarrow, numpy)
  are not built from source by Homebrew

### NPM package formulas (db-schema-toolkit, insta-who-unfollowed-me)
- Download from npmjs.org registry
- Require `node` dependency
- A package with runtime dependencies is installed with `npm install *std_npm_args`
  (insta-who-unfollowed-me); a self-contained bundle is only copied (db-schema-toolkit)

### Formulas depending on another formula of this tap (web-watcher → webindex)
- Declare it as `depends_on "maxgfr/tap/<name>"` (fully qualified, next to the system deps)
- The update workflow only rewrites `url`/`sha256` (web-watcher has no `version` line: brew audit flags it as redundant with the URL, and the workflow reads the current tag from `url`), so the `depends_on` line survives bumps
- Bump the dependency's own formula first when the dependent needs a newer version of it

## Cron schedule (UTC)

| Hour | Formula |
|------|---------|
| 0 | binance-historical |
| 1 | copyable-pdf |
| 2 | package-checker |
| 3 | web-watcher |
| 4 | ratio-master |
| 5 | snatch |
| 6 | subtool |
| 7 | git-pilot |
| 8 | git-recap |
| 9 | rshc |
| 10 | db-schema-toolkit |
| 11 | claude-code-switch |
| 12 | github-helpers |
| 13 | llm-models |
| 14 | conforme |
| 15 | andro |
| 16 | claudfeine |
| 17 | codexfeine |
| 18 | codeindex |
| 19 | sift |
| 20 | webindex |
| 21 | codexify |
| 22 | scopelet |
| 23 | secretgate |
| 0:30 | swarmdeck |
| 1:30 | troupe |
| 2:30 | veil |
| 3:30 | pdfvault |
| 4:30 | aparte |
| 5:30 | nuee |
| 6:30 | obscura |
| 7:30 | hush |
| 8:30 | termrevive |
| 9:30 | verbatim |
| 10:30 | pixvault |
| 11:30 | otpx |
| 12:30 | nubes |
| 13:30 | leboncoin-cdp |
| 14:30 | webslm |
| 15:30 | pqbox |
| 16:30 | harn |
| 17:30 | mattermost-helpers |
| 18:30 | insta-who-unfollowed-me |
| every 2 h at :45 | crible |

All formulas have an update workflow — never leave one manually updated
(codeindex stayed frozen at v2.6.0 for 7 minor releases because of that).
Note for codeindex: its update workflow must NOT use `releases/latest` — the
repo also publishes the `embed-model-v1` asset release, which is not an
engine tag; filter release tags on `^v[0-9]` instead.

Note for llm-models: the maxgfr/llm-models repo also releases its
`llm-connect` library as `llm-connect-v*` tags, which carry no llm-models
binary and are often the repo's latest release. The update workflow must NOT
use `releases/latest`: it picks the newest `^v[0-9]` release, and downloads
with `curl -f` so a missing asset fails the run instead of checksumming a 404
page (the formula once shipped `llm-connect-v2.0.0` with the 404's digest on
every platform). Like aparte, the formula has no `version` line (brew scans
`1.12.0` from the `v1.12.0` URLs; a `version "v…"` line fails `brew style`), and
the workflow reads the current tag from the first `url`.

Note for sift: `homebrew/core` ships an unrelated `sift` (a grep alternative),
so the formula carries `conflicts_with "sift"`. Without it Homebrew fails at
link time with nothing the user can act on. sift also publishes a Windows
binary, which Homebrew does not install — the update workflow deliberately
checksums only the four macOS/Linux artifacts.

Note for scopelet: it breaks two tap conventions on purpose. Its release assets
are named by Rust target triple (`scopelet-aarch64-apple-darwin`), not
`<name>-<platform>-<arch>`, and its formula stores the bare `0.5.4` while the
URLs keep the `v0.5.4` tag — `brew style` rejects a leading `v`, so the update
workflow carries both `version` (tag, for URLs) and `number` (bare, for the
formula and the up-to-date check). Comparing the bare version against the tag
would rewrite and commit the formula on every run. The release also publishes
`scopelet.skill` and `SHA256SUMS`, which are not Homebrew artifacts and are not
checksummed.

Note for secretgate: the binaries are Bun-compiled (`bun build --compile`),
so they are large (60–80 MB) and need no Node. The release also publishes
`secretgate.mjs` (the skill's Node bundle) and `SHA256SUMS`, which are not
Homebrew artifacts and are not checksummed. `secretgate init` pins a copy of
the binary under `~/.secretgate/bin`, so the formula's `caveats` tell users to
re-run it after `brew upgrade`.

Note for swarmdeck: every hour slot was taken, so it runs at 00:30. It is a
source formula like snatch: the release's source tarball, with `cli/`, `lib/`,
`mcp/` and `package*.json` installed into `libexec` and `npm ci --omit=dev
--ignore-scripts` run there (only the MCP server has dependencies; the dev ones
are the site's tests). Two commands are written with `write_env_script` so they
run on Homebrew's node: `swarmdeck` and `swarmdeck-mcp`. Like web-watcher it has
no `version` line, and the workflow reads the current tag from `url`. swarmdeck
releases by semantic-release (a release for every feat or fix on its main, with
package.json bumped in the tagged commit), so the formula test's `--version` check
matches the tag.

Note for troupe: like secretgate its binaries are Bun-compiled (60–80 MB, no
Node), the x64 ones on Bun's baseline runtime, the macOS ones re-signed ad
hoc. Like web-watcher it has no `version` line (brew audit flags it as
redundant with the URLs' `v0.4.0`), and the workflow reads the current tag
from the first `url`. troupe releases by semantic-release (a release for every feat or fix
on its main, the version injected at build time), so the formula test's
`--version` check matches the tag. Its release workflow attaches the binaries
a few minutes after the GitHub Release is published: a run in between fails
its download and the next run updates. The release's other assets
(`troupe-cli-<version>.mjs`, the browser edition zip, `SHA256SUMS`) are not
Homebrew artifacts. The studio itself runs with Docker; the formula's
`caveats` say so.

Note for veil: the maxgfr/veil repo is a web app plus a Rust CLI, and only its
`cli-v*` tags are CLI releases, so the update workflow picks the newest
`^cli-v[0-9]` release instead of `releases/latest`. Like scopelet, assets are
named by Rust target triple (`veil-aarch64-apple-darwin`) and the formula keeps
the bare `0.1.0` while the URLs keep the `cli-v0.1.0` tag (`version` = tag for
URLs, `number` = bare for the formula and the up-to-date check). The release's
`SHA256SUMS` is not a Homebrew artifact. The formula test runs `veil new`,
which prints a room link offline.

Note for verbatim: a Rust binary (about 25 MB, ONNX Runtime linked in) that
`depends_on "ffmpeg"`, which it calls to decode audio and to cut. There is no
Intel macOS binary (ONNX Runtime ships no prebuilt library for
x86_64-apple-darwin): the macOS block holds the arm64 URL only, behind
`depends_on arch: :arm64`, and the update workflow checksums three artifacts
(macos-arm64, linux-arm64, linux-x64). Assets are named
`verbatim-<platform>-<arch>`; like pdfvault there is no `version` line
and the workflow reads the current tag from the first `url`. Releases come
from semantic-release, with the version stamped into the Cargo workspace at
build time, so the formula test's `--version` check matches the tag. The
binaries are attached a few minutes after the GitHub Release (a run in
between fails its download; the next one updates). The speech model (~670 MB)
is never bundled: `verbatim model download` or the first transcription
fetches it. The test runs offline on a generated tone: `verbatim info`, a plan from
options (`--delete-last`, `--delete`) and a render, and it checks `verbatim
skill`. Since v2 the CLI takes options only (the agent skill reads requests); `caveats` point to
`npx skills add maxgfr/verbatim`. The release's `SHA256SUMS` is not a Homebrew
artifact.

Note for pdfvault: like troupe its binaries are Bun-compiled (about 95 MB:
the wasm engine and the 12 MB of OCR models are embedded, no Node or Bun
needed), the x64 ones on Bun's baseline runtime, the macOS ones re-signed ad
hoc on a macOS runner. Like troupe it has no `version` line and the workflow
reads the current tag from the first `url`. pdfvault releases by
semantic-release (a release for every feat or fix on its main, the version
stamped at build time), so the formula test's `--version` check matches the
tag. Its release workflow attaches the binaries a few minutes after the
GitHub Release is published: a run in between fails its download and the next
run updates. The release's Windows binaries and `SHA256SUMS` are not Homebrew
artifacts. The formula test writes a one-page PDF and rotates it offline,
and checks `pdfvault skill` prints the agent skill; `caveats` point to
`npx skills add maxgfr/pdfvault` (the CLI no longer installs the skill itself).

Note for pixvault: the photo sibling of pdfvault, released the same way.
Its binaries are Bun-compiled (about 130 MB: the codecs, ONNX Runtime and
three fonts are embedded, no Node or Bun needed; the AI models are not, they
download on first use into the user cache, pinned by revision and SHA-256), the
x64 ones on Bun's baseline runtime, the macOS ones re-signed ad hoc on a macOS
runner. No `version` line: the workflow reads the current tag from the first
`url`. pixvault releases by semantic-release (the version stamped at build
time), so the formula test's `--version` check matches the tag. Its release
workflow attaches the binaries a few minutes after the GitHub Release is
published: a run in between fails its download and the next run updates.
`SHA256SUMS` is not a Homebrew artifact. The formula test is offline: a 4×3 PNG
converted to JPEG and read back with `inspect --json`; `caveats` say where the
AI models go.

Note for aparte and nuee: Rust CLIs released like veil, with assets named by
Rust target triple (`aparte-aarch64-apple-darwin`) and a `SHA256SUMS` that is
not a Homebrew artifact, but tagged `v*` (`v1.2.0`). brew scans the version
from those URLs, so like troupe the formulas have no `version` line (brew
audit flags it as redundant) and the workflows read the current tag from the
first `url`; they pick the newest `^v[0-9]` release rather than
`releases/latest`. Both formula tests are offline: `aparte selftest` (plain and
`--json`), and `nuee selftest` plus `nuee id` run twice against a config dir in
`testpath`, which must create the identity key once and print the same id. The
aparte CLI has no vault command yet, so its test has no vault round trip.
nuee is dual-licensed: `license any_of: ["MIT", "Apache-2.0"]`.

Note for pqbox: a Rust CLI released exactly like aparte: `v*` tags (the
workflow picks the newest `^v[0-9]` release), assets named by Rust target triple
(`pqbox-aarch64-apple-darwin`), no `version` line (brew scans `1.0.0` from the
`v1.0.0` URLs; the workflow reads the current tag from the first `url`). The
release also publishes Python wheels, an sdist, an npm tarball and
`SHA256SUMS`, which are not Homebrew artifacts and are not checksummed. No
homebrew-core formula or cask is named `pqbox`, so there is no `conflicts_with`.
The formula test is offline: `--version`, and `pqbox selftest` (seal/open and
sign/verify round trips with tamper refusal, plus frozen known answers).

Note for obscura: the maxgfr/obscura repo is a web app plus a Rust CLI released
exactly like veil: only its `cli-v*` tags are CLI releases (the workflow picks
the newest `^cli-v[0-9]` release), assets are named by Rust target triple
(`obscura-aarch64-apple-darwin`), `SHA256SUMS` is not a Homebrew artifact, and
the formula has no `version` line (brew scans it from the `cli-v…` URLs; the
workflow reads the current one back from the first `url`). Like sift, it
carries `conflicts_with "obscura"`: homebrew-core ships an unrelated `obscura`
(a headless browser) with the same binary name, so users install it as
`maxgfr/tap/obscura`. The formula test is offline: `obscura new` prints a
studio link (`…/obscura/#s=…`) and `obscura selftest` runs a seal/open round
trip, a wrong-passphrase refusal and a link round trip.

Note for nubes: the maxgfr/nubes repo is a web app plus a Rust CLI released
exactly like obscura and hush: only its `cli-v*` tags are CLI releases (the
workflow picks the newest `^cli-v[0-9]` release), assets are named by Rust
target triple (`nubes-aarch64-apple-darwin`), `SHA256SUMS` is not a Homebrew
artifact, and the formula has no `version` line (brew scans it from the
`cli-v…` URLs; the workflow reads the current one back from the first `url`).
No homebrew-core formula or cask is named `nubes`, so there is no
`conflicts_with`. The formula test is offline: `nubes selftest` replays the
sync engine's test vectors and `nubes skill` prints the agent skill.

Note for hush: the maxgfr/hush repo is a web app plus a Rust CLI released
exactly like veil and obscura: only its `cli-v*` tags are CLI releases (the
workflow picks the newest `^cli-v[0-9]` release), assets are named by Rust
target triple (`hush-aarch64-apple-darwin`), `SHA256SUMS` is not a Homebrew
artifact, and the formula has no `version` line (brew scans it from the
`cli-v…` URLs; the workflow reads the current one back from the first `url`).
homebrew-cask ships an unrelated `hush` app (a Safari content blocker), with no
binary in common, so there is no `conflicts_with`; the README tells users to
install `maxgfr/tap/hush` by its full name. The formula test is offline:
`hush new` prints a link (`…/hush/#<version>.s.<43 chars>.<expiry>`, version 1 or later).

Note for termrevive: a macOS-only Rust CLI (it drives Ghostty through
AppleScript and reads the macOS process table), so the formula has
`depends_on :macos` and only an `on_macos` block, and the workflow checksums the
two macOS artifacts. Otherwise it is released like aparte: `v*` tags by
semantic-release, assets named by Rust target triple
(`termrevive-aarch64-apple-darwin`), a `SHA256SUMS` that is not a Homebrew
artifact, no `version` line (the workflow reads the current tag from the first
`url`). The formula test is offline: `--version`, and `termrevive list` against
an empty `XDG_STATE_HOME` in `testpath` prints `no snapshot yet` without touching
any terminal, and `termrevive skill` prints the bundled agent skill. `caveats`
name the supported terminals and coding agents and point to `termrevive doctor --fix` (the settings Ghostty, iTerm2, kitty and
Terminal.app need for a restore) and to `npx skills add maxgfr/termrevive`.

Note for crible: a Python CLI (DuckDB, pyarrow, pandas) installed like
copyable-pdf: the tag's source tarball, whose `uv.lock` pins every dependency,
goes to `libexec` and `bin/crible` is a wrapper that runs
`$(brew --prefix)/var/crible/venv/bin/crible`. The wrapper builds that venv with
`uv sync --frozen --no-dev --no-editable --compile-bytecode` on a uv-managed
Python 3.12 (in `var/crible/python`) when its `.crible-<version>` stamp is
missing, under a `mkdir` lock because agents start several crible processes at
once; `post_install_steps` runs `crible --version` to build it at install time
(about 3 minutes the first time, less on upgrades thanks to `var/crible/uv-cache`).
Homebrew moves `README.md` to the prefix, so the formula copies it into
`libexec` itself: the package build reads it. The repo also publishes the
rolling `data-latest` release (the dataset), so the update workflow picks the
newest `^v[0-9]` release, not `releases/latest`. crible releases by
semantic-release, often several times a day, and ultrastock pins its tags, so
the workflow runs every 2 hours (at :45, off the other slots) instead of once a
day. No `version` line: brew scans it from the `v…` URL and the workflow reads
it back from there. The formula test checks `--version` against the formula's
version, and `--help`.

Note for webslm: a Rust CLI released like scopelet: `v*` tags (pushed by
hand, the release workflow checks the tag against the Cargo workspace version),
assets named by Rust target triple (`webslm-aarch64-apple-darwin`), no
`version` line (brew scans `0.1.0` from the `v0.1.0` URLs, and the workflow
compares the bare number read back from the first `url`). The release also
publishes static `*-unknown-linux-musl` binaries (used by its Docker image) and
`SHA256SUMS`, which are not Homebrew artifacts and are not checksummed. Models
are not bundled: they download on first use into the user cache
(`~/Library/Caches/webslm` or `~/.cache/webslm`). The formula test is offline:
`--version`, and `webslm ls` against an empty `WEBSLM_CACHE_DIR` in `testpath`.

Note for leboncoin-cdp: a source formula like snatch, but with no npm step:
`scripts/leboncoin.mjs` is a zero-dependency Node ESM bundle (node >= 18).
`scripts`, `assets`, `references` and `SKILL.md` go to `libexec` with their
relative layout kept, because the bundle resolves its example annonce as
`../assets/example-annonce` from `import.meta.url` (`doctor` without a slug
walks the deposit wizard with it). `bin/leboncoin` is a `write_env_script`
wrapper that runs the bundle on Homebrew's node. Like swarmdeck it has no `version` line, and the
workflow reads the current tag from `url`. The formula test is offline:
`--version` against the tag, `--help`, and `validate` on the bundled example
annonce. `caveats` name the Chromium-based browser (Chrome or Brave) the
scraper and CDP commands drive, and point to `npx skills add maxgfr/leboncoin-cdp`.

Note for insta-who-unfollowed-me: an npm package formula whose workflow reads the
version from npm, not from the GitHub release: npm can serve a version some time
after the release exists. Password logins run instagrapi in a virtualenv that the
CLI creates in `~/.insta-who-unfollowed-me/python` with the `python3` on its PATH, so
the formula depends on a versioned Python and `bin/insta-who-unfollowed-me` is a
`write_env_script` wrapper that puts it, and Homebrew's node, first on the PATH.
The dependency keeps `brew autoremove` from deleting the Python the virtualenv links
to. When moving to another Python, change `python@3.x` on both lines of the
formula; from 1.7.4 the CLI rebuilds the virtualenv itself. The formula test is
offline: `--version`, and a malformed `--sessionid` refused before any request.

Note for mattermost-helpers: a single bash script like github-helpers (bash 3.2,
so no `bash` dependency). It has a `service` block: `brew services start` runs
`mattermost-helpers keep-online`, which needs a saved login. `server-backup` and
`server-cleanup` need `pg_dump` and `psql`, only on a Mattermost server, so they
are not dependencies. The script generates its own bash and zsh completions. The
formula test is offline.

## Conventions
- Workflow files: `update-<formula-name>.yml`
- Formula class names: PascalCase (e.g., `BinanceHistorical`, `LlmModels`)
- Binary naming: `<name>-<platform>-<arch>` (e.g., `llm-models-macos-arm64`)
- Commit messages: `chore: update <name> to <version>`
- All formulas use MIT license (nuee: MIT or Apache-2.0)
