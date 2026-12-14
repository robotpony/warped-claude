#!/usr/bin/env bash
# Sets up, checks, repairs or removes warped-claude on this machine.
#
#   install.sh [--apply] [--github] [--with-space-command]
#       Adds this folder (or the GitHub repo, with --github) as the
#       warped-claude plugin marketplace, installs and enables the five
#       plugins at user scope, and symlinks home/CLAUDE.md and home/rules
#       into ~/.claude. If ~/.claude is still the old repo, hands off to
#       migrate.sh instead. --with-space-command also adds the Space Command
#       marketplace from GitHub and installs its plugin.
#   install.sh --check
#       Checks the setup; exits non-zero if anything fails.
#   install.sh --settings [--apply]
#       Merges home/settings.example.json's attribution, permissions.deny and
#       enabledPlugins into ~/.claude/settings.json, adding only.
#   install.sh --remove [--apply]
#       Removes the symlinks, the five plugins and the marketplace.
#
# Dry run by default: prints what it would do and changes nothing. Pass
# --apply to act. Safe to run again; finished steps are skipped.

set -euo pipefail

MARKETPLACE=warped-claude
GITHUB_REPO=robotpony/warped-claude
SC_REPO=robotpony/space-command-app
SC_MARKETPLACE=space-command
SC_ID=space-command@space-command
PLUGINS=(warped mx vault eat commander)
LINKS=(CLAUDE.md rules)
REPO_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)
CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
SETTINGS="$CLAUDE_DIR/settings.json"
EXAMPLE="$REPO_DIR/home/settings.example.json"
HOOK="$REPO_DIR/plugins/commander/hooks/check-commit-message.sh"
STAMP=$(date +%Y%m%d-%H%M%S)

MODE=install
APPLY=0
SOURCE="$REPO_DIR"
WITH_SC=0

usage() {
    sed -n '2,20s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"
}

set_mode() {
    [ "$MODE" = install ] || { echo "install.sh: pick one of --check, --settings, --remove" >&2; exit 2; }
    MODE=$1
}

while [ $# -gt 0 ]; do
    case "$1" in
        --apply) APPLY=1 ;;
        --github) SOURCE="$GITHUB_REPO" ;;
        --with-space-command) WITH_SC=1 ;;
        --check) set_mode check ;;
        --settings) set_mode settings ;;
        --remove) set_mode remove ;;
        -h|--help) usage; exit 0 ;;
        *) echo "install.sh: unknown option: $1" >&2; usage >&2; exit 2 ;;
    esac
    shift
done

say() { printf '%s\n' "$*"; }
act() {
    # act <description> <command...>: run it with --apply, else just say it.
    local what=$1; shift
    if [ "$APPLY" -eq 1 ]; then
        say "  $what"
        "$@"
    else
        say "  would: $what"
    fi
}
header() {
    if [ "$APPLY" -eq 1 ]; then say "$1 (applying changes)"
    else say "$1 (dry run: nothing changes; pass --apply to act)"; fi
}

for tool in claude jq; do
    command -v "$tool" >/dev/null 2>&1 || { echo "install.sh: needs $tool on PATH" >&2; exit 1; }
done
[ -f "$REPO_DIR/.claude-plugin/marketplace.json" ] || {
    echo "install.sh: no .claude-plugin/marketplace.json in $REPO_DIR" >&2; exit 1; }

markets() { claude plugin marketplace list --json; }
plugins_json() { claude plugin list --json; }
has_market() { printf '%s' "$1" | jq -e --arg n "$2" 'any(.[]; .name == $n)' >/dev/null; }
market_source() {
    printf '%s' "$1" | jq -r --arg n "$2" '.[] | select(.name == $n) | (.path // .repo // .url // .source // "")'
}
plugin_state() {
    printf '%s' "$1" | jq -r --arg id "$2" \
        'map(select(.id == $id)) | if length == 0 then "missing" elif .[0].enabled then "enabled" else "disabled" end'
}
# Where a link should point, and whether it already does.
link_target() { readlink "$CLAUDE_DIR/$1" 2>/dev/null || true; }

# Runs the commit hook on a commit with a Claude trailer; true if it denies.
# The text is built in pieces so this script never holds the whole trailer.
hook_denies() {
    local t c out
    t="Co-Authored"; t="$t-By: Claude <noreply@anthropic.com>"
    c="git"; c="$c commit"
    out=$(jq -n --arg cmd "$c -m \"x

$t\"" '{tool_name:"Bash",tool_input:{command:$cmd}}' | sh "$HOOK" 2>/dev/null) || true
    grep -q '"deny"' <<<"$out"
}

# --------------------------------------------------------------------------
do_install() {
    if [ -d "$CLAUDE_DIR/.git" ] && [ -z "${WARPED_CLAUDE_MIGRATING:-}" ]; then
        say "$CLAUDE_DIR is still the old warped-claude repo: handing off to migrate.sh,"
        say "which moves it aside and then runs this script again."
        say ""
        local args=()
        [ "$APPLY" -eq 1 ] && args+=(--apply)
        [ "$SOURCE" = "$GITHUB_REPO" ] && args+=(--github)
        [ "$WITH_SC" -eq 1 ] && args+=(--with-space-command)
        exec "$REPO_DIR/migrate.sh" "${args[@]+"${args[@]}"}"
    fi

    header "Installing warped-claude"
    say "  repo:   $REPO_DIR"
    say "  source: $SOURCE"
    say "  target: $CLAUDE_DIR"
    say ""

    say "Marketplace"
    local m cur
    m=$(markets)
    cur=$(market_source "$m" "$MARKETPLACE")
    if ! has_market "$m" "$MARKETPLACE"; then
        act "add marketplace $MARKETPLACE from $SOURCE" claude plugin marketplace add --scope user "$SOURCE"
    elif [ "$cur" = "$SOURCE" ]; then
        say "  ok: $MARKETPLACE already added from $SOURCE"
    else
        say "  note: $MARKETPLACE is already added from $cur, not $SOURCE."
        say "        Leaving it. To switch: install.sh --remove --apply, then run this again."
    fi
    if [ "$WITH_SC" -eq 1 ]; then
        if has_market "$m" "$SC_MARKETPLACE"; then
            say "  ok: $SC_MARKETPLACE already added from $(market_source "$m" "$SC_MARKETPLACE")"
        else
            act "add marketplace $SC_MARKETPLACE from $SC_REPO" claude plugin marketplace add --scope user "$SC_REPO"
        fi
    fi
    say ""

    say "Plugins (user scope)"
    local installed p id
    installed=$(plugins_json)
    for p in "${PLUGINS[@]}"; do
        id="$p@$MARKETPLACE"
        case "$(plugin_state "$installed" "$id")" in
            enabled)  say "  ok: $id installed and enabled" ;;
            disabled) act "enable $id" claude plugin enable --scope user "$id" ;;
            *)        act "install $id" claude plugin install --scope user "$id" ;;
        esac
    done
    case "$(plugin_state "$installed" "$SC_ID")" in
        enabled) say "  ok: $SC_ID enabled" ;;
        disabled)
            if [ "$WITH_SC" -eq 1 ]; then act "enable $SC_ID" claude plugin enable --scope user "$SC_ID"
            else say "  note: $SC_ID is disabled (--with-space-command enables it)"; fi ;;
        *)
            if [ "$WITH_SC" -eq 1 ]; then act "install $SC_ID" claude plugin install --scope user "$SC_ID"
            else say "  note: $SC_ID is not installed (--with-space-command installs it)"; fi ;;
    esac
    say ""

    say "Global rules (symlinks into $CLAUDE_DIR)"
    if [ -d "$CLAUDE_DIR/.git" ]; then
        say "  later: migrate.sh makes these links once it has moved $CLAUDE_DIR/.git aside"
    else
        [ -d "$CLAUDE_DIR" ] || act "create $CLAUDE_DIR" mkdir -p "$CLAUDE_DIR"
        local name src dst target
        for name in "${LINKS[@]}"; do
            src="$REPO_DIR/home/$name"
            dst="$CLAUDE_DIR/$name"
            [ -e "$src" ] || { say "  error: $src is missing" >&2; exit 1; }
            if [ -L "$dst" ]; then
                target=$(readlink "$dst")
                if [ "$target" = "$src" ]; then
                    say "  ok: $dst -> $src"
                    continue
                fi
                act "move symlink $dst (-> $target) to $dst.backup-$STAMP" mv "$dst" "$dst.backup-$STAMP"
            elif [ -e "$dst" ]; then
                if diff -r "$src" "$dst" >/dev/null 2>&1; then
                    act "remove $dst (identical to $src)" rm -rf "$dst"
                else
                    act "back up $dst to $dst.backup-$STAMP (it differs from $src)" mv "$dst" "$dst.backup-$STAMP"
                fi
            fi
            act "link $dst -> $src" ln -s "$src" "$dst"
        done
    fi
    say ""

    if [ "$APPLY" -eq 1 ]; then say "Done. Run install.sh --check, then start a new session."
    else say "Dry run only. Run again with --apply to make these changes."; fi
}

# --------------------------------------------------------------------------
do_check() {
    say "Checking warped-claude on this machine ($CLAUDE_DIR)"
    local fails=0 installed p id st name target folder
    pass() { say "  ok:   $*"; }
    fail() { say "  FAIL: $*"; fails=$((fails + 1)); }
    warn() { say "  warn: $*"; }

    installed=$(plugins_json)
    for p in "${PLUGINS[@]}"; do
        id="$p@$MARKETPLACE"
        st=$(plugin_state "$installed" "$id")
        if [ "$st" != enabled ]; then
            fail "$id is $st (install.sh --apply)"
            continue
        fi
        folder=$(printf '%s' "$installed" | jq -r --arg id "$id" '.[] | select(.id == $id) | .readFromFolder // empty')
        if [ "$folder" = "$REPO_DIR/plugins/$p" ]; then
            pass "$id enabled, loads in place from this repo"
        elif [ -n "$folder" ]; then
            fail "$id loads from $folder, not this repo"
        else
            # Copied into the cache (a GitHub marketplace): compare with the repo.
            local path
            path=$(printf '%s' "$installed" | jq -r --arg id "$id" '.[] | select(.id == $id) | .installPath')
            if diff -rq "$REPO_DIR/plugins/$p" "$path" >/dev/null 2>&1; then
                pass "$id enabled, cached copy matches this repo"
            else
                fail "$id: cached copy at $path differs from this repo (bump its version, then claude plugin update $id)"
            fi
        fi
    done
    st=$(plugin_state "$installed" "$SC_ID")
    if [ "$st" = enabled ]; then pass "$SC_ID enabled"
    else warn "$SC_ID is $st (install.sh --with-space-command --apply)"; fi

    for name in "${LINKS[@]}"; do
        target=$(link_target "$name")
        if [ -L "$CLAUDE_DIR/$name" ] && [ "$target" = "$REPO_DIR/home/$name" ]; then
            pass "$CLAUDE_DIR/$name -> $target"
        elif [ -L "$CLAUDE_DIR/$name" ]; then
            fail "$CLAUDE_DIR/$name points at $target, not $REPO_DIR/home/$name (install.sh --apply)"
        else
            fail "$CLAUDE_DIR/$name is not a symlink into this repo (install.sh --apply)"
        fi
    done

    if [ -e "$CLAUDE_DIR/.git" ]; then fail "$CLAUDE_DIR/.git exists: still the old layout (install.sh --apply migrates it)"
    else pass "no $CLAUDE_DIR/.git"; fi

    if hook_denies; then pass "the commit hook denies a Claude trailer"
    else fail "the commit hook did not deny a Claude trailer ($HOOK)"; fi

    if [ ! -f "$SETTINGS" ]; then
        warn "no $SETTINGS (install.sh --settings --apply makes one)"
    elif ! jq empty "$SETTINGS" 2>/dev/null; then
        fail "$SETTINGS is not valid JSON"
    elif jq -e '(.hooks // {}) | tostring | test("\\.claude/skills/")' "$SETTINGS" >/dev/null; then
        fail "$SETTINGS has a hook pointing under ~/.claude/skills/ (left from the old layout; remove it by hand)"
    else
        pass "no hooks in settings.json point under ~/.claude/skills/"
    fi

    say ""
    if [ "$fails" -eq 0 ]; then say "All checks passed."
    else say "$fails check(s) failed."; exit 1; fi
}

# --------------------------------------------------------------------------
do_settings() {
    header "Merging $EXAMPLE into $SETTINGS"
    say "Adds attribution keys, permissions.deny entries and enabledPlugins that are"
    say "missing. Keeps every existing value, even where the example differs."
    say ""
    local cur merged tmp
    if [ -f "$SETTINGS" ]; then
        jq empty "$SETTINGS" 2>/dev/null || { echo "install.sh: $SETTINGS is not valid JSON; fix it first" >&2; exit 1; }
        cur=$(cat "$SETTINGS")
    else
        say "  $SETTINGS doesn't exist: it would be created."
        cur='{}'
    fi
    merged=$(printf '%s' "$cur" | jq --slurpfile ex "$EXAMPLE" '
        def addmissing($new): . as $c | $c + ($new | with_entries(select(.key as $k | $c | has($k) | not)));
        .attribution = ((.attribution // {}) | addmissing($ex[0].attribution // {}))
        | .permissions = ((.permissions // {})
            | .deny = ((.deny // []) as $d | $d + (($ex[0].permissions.deny // []) - $d)))
        | .enabledPlugins = ((.enabledPlugins // {}) | addmissing($ex[0].enabledPlugins // {}))')

    # Values kept that differ from the example.
    printf '%s' "$cur" | jq -r --slurpfile ex "$EXAMPLE" '
        def diffs($sect): (($ex[0][$sect] // {}) | to_entries[]) as $e
            | (.[$sect] // {}) as $c
            | select(($c | has($e.key)) and $c[$e.key] != $e.value)
            | "  kept: \($sect).\($e.key) is \($c[$e.key] | tojson) (the example says \($e.value | tojson))";
        diffs("attribution"), diffs("enabledPlugins")'

    tmp=$(mktemp)
    printf '%s\n' "$merged" > "$tmp"
    if diff -q <(printf '%s' "$cur" | jq .) "$tmp" >/dev/null; then
        say "  ok: nothing to add"
        rm -f "$tmp"
        return
    fi
    say "Changes (settings.json as jq formats it, then merged):"
    diff -u --label "settings.json" --label "settings.json (merged)" <(printf '%s' "$cur" | jq .) "$tmp" | sed 's/^/  /' || true
    say ""
    if [ "$APPLY" -eq 1 ]; then
        if [ -f "$SETTINGS" ]; then
            cp -p "$SETTINGS" "$SETTINGS.backup-$STAMP"
            say "  backed up to $SETTINGS.backup-$STAMP"
        else
            mkdir -p "$CLAUDE_DIR"
        fi
        mv "$tmp" "$SETTINGS"
        say "  wrote $SETTINGS"
    else
        rm -f "$tmp"
        say "Dry run only. Run again with --apply to back up settings.json and write this."
    fi
}

# --------------------------------------------------------------------------
do_remove() {
    header "Removing warped-claude"
    say "Leaves settings.json, the Space Command plugin and this repo alone."
    say ""
    say "Symlinks"
    local name target
    for name in "${LINKS[@]}"; do
        target=$(link_target "$name")
        if [ -L "$CLAUDE_DIR/$name" ]; then
            case "$target" in
                "$REPO_DIR/home/"*) act "remove link $CLAUDE_DIR/$name (-> $target)" rm "$CLAUDE_DIR/$name" ;;
                *) say "  left: $CLAUDE_DIR/$name points at $target, not into this repo" ;;
            esac
        elif [ -e "$CLAUDE_DIR/$name" ]; then
            say "  left: $CLAUDE_DIR/$name is a real file, not a link this script made"
        else
            say "  ok: no $CLAUDE_DIR/$name"
        fi
    done
    say ""
    say "Plugins"
    local installed p id
    installed=$(plugins_json)
    for p in "${PLUGINS[@]}"; do
        id="$p@$MARKETPLACE"
        if [ "$(plugin_state "$installed" "$id")" = missing ]; then say "  ok: $id not installed"
        else act "uninstall $id" claude plugin uninstall --scope user "$id"; fi
    done
    say ""
    say "Marketplace"
    if has_market "$(markets)" "$MARKETPLACE"; then
        act "remove marketplace $MARKETPLACE" claude plugin marketplace remove "$MARKETPLACE"
    else
        say "  ok: no $MARKETPLACE marketplace"
    fi
    say ""
    if [ "$APPLY" -eq 1 ]; then say "Done. ~/.claude has no global CLAUDE.md or rules now; install.sh --apply puts them back."
    else say "Dry run only. Run again with --apply to remove these."; fi
}

case "$MODE" in
    install) do_install ;;
    check) do_check ;;
    settings) do_settings ;;
    remove) do_remove ;;
esac
