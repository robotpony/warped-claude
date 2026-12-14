#!/usr/bin/env bash
# Installs warped-claude on this machine:
#   1. adds this folder (or the GitHub repo, with --github) as the
#      warped-claude plugin marketplace, at user scope
#   2. installs and enables the five plugins at user scope
#   3. symlinks home/CLAUDE.md and home/rules into ~/.claude
#
# Dry run by default: prints what it would do and changes nothing.
# Pass --apply to act. Safe to run again; finished steps are skipped.
#
# A real file or folder already at ~/.claude/CLAUDE.md or ~/.claude/rules is
# replaced only if it matches home/ exactly. Otherwise it's moved to
# <name>.backup-<timestamp> first, and the script says so.

set -euo pipefail

MARKETPLACE=warped-claude
GITHUB_REPO=robotpony/warped-claude
PLUGINS=(warped mx vault eat commander)
REPO_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)
CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
LINKS=(CLAUDE.md rules)

APPLY=0
SOURCE="$REPO_DIR"

usage() {
    cat <<EOF
Usage: install.sh [--apply] [--github]

  --apply    make the changes (without it, only print them)
  --github   add the marketplace from $GITHUB_REPO instead of this folder
             (the symlinks still point into this folder)
EOF
}

while [ $# -gt 0 ]; do
    case "$1" in
        --apply) APPLY=1 ;;
        --github) SOURCE="$GITHUB_REPO" ;;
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

for tool in claude jq; do
    command -v "$tool" >/dev/null 2>&1 || { echo "install.sh: needs $tool on PATH" >&2; exit 1; }
done
[ -f "$REPO_DIR/.claude-plugin/marketplace.json" ] || {
    echo "install.sh: no .claude-plugin/marketplace.json in $REPO_DIR" >&2; exit 1; }

if [ "$APPLY" -eq 1 ]; then say "Installing warped-claude (applying changes)"
else say "Installing warped-claude (dry run: nothing changes; pass --apply to act)"; fi
say "  repo:   $REPO_DIR"
say "  source: $SOURCE"
say "  target: $CLAUDE_DIR"
say ""

# 1. Marketplace -------------------------------------------------------------
say "Marketplace"
MARKETS=$(claude plugin marketplace list --json)
CURRENT=$(printf '%s' "$MARKETS" | jq -r --arg n "$MARKETPLACE" \
    '.[] | select(.name == $n) | (.path // .repo // .url // .source // "")')
if [ -z "$CURRENT" ] && ! printf '%s' "$MARKETS" | jq -e --arg n "$MARKETPLACE" 'any(.[]; .name == $n)' >/dev/null; then
    act "add marketplace $MARKETPLACE from $SOURCE" \
        claude plugin marketplace add --scope user "$SOURCE"
elif [ "$CURRENT" = "$SOURCE" ]; then
    say "  ok: $MARKETPLACE already added from $SOURCE"
else
    say "  note: $MARKETPLACE is already added from $CURRENT, not $SOURCE."
    say "        Leaving it. To switch: claude plugin marketplace remove $MARKETPLACE, then run this again."
fi
say ""

# 2. Plugins -----------------------------------------------------------------
say "Plugins (user scope)"
INSTALLED=$(claude plugin list --json)
for p in "${PLUGINS[@]}"; do
    id="$p@$MARKETPLACE"
    state=$(printf '%s' "$INSTALLED" | jq -r --arg id "$id" \
        'map(select(.id == $id)) | if length == 0 then "missing" elif .[0].enabled then "enabled" else "disabled" end')
    case "$state" in
        enabled)  say "  ok: $id installed and enabled" ;;
        disabled) act "enable $id" claude plugin enable --scope user "$id" ;;
        *)        act "install $id" claude plugin install --scope user "$id" ;;
    esac
done
sc=$(printf '%s' "$INSTALLED" | jq -r 'map(select(.id == "space-command@space-command")) | if length == 0 then "missing" elif .[0].enabled then "enabled" else "disabled" end')
case "$sc" in
    enabled) say "  ok: space-command@space-command enabled (installed separately)" ;;
    *) say "  note: space-command@space-command is $sc. It comes from the space-command-app repo; install it from there." ;;
esac
say ""

# 3. Symlinks into ~/.claude -------------------------------------------------
say "Global rules (symlinks into $CLAUDE_DIR)"
STAMP=$(date +%Y%m%d-%H%M%S)
if [ -d "$CLAUDE_DIR/.git" ]; then
    say "  skipped: $CLAUDE_DIR is still a git repo (the old warped-claude layout)."
    say "           migrate.sh moves it aside and then makes these links."
    say "           Until then, its commands and skills load beside the plugins'."
else
    [ -d "$CLAUDE_DIR" ] || act "create $CLAUDE_DIR" mkdir -p "$CLAUDE_DIR"
    for name in "${LINKS[@]}"; do
        src="$REPO_DIR/home/$name"
        dst="$CLAUDE_DIR/$name"
        if [ ! -e "$src" ]; then
            say "  error: $src is missing" >&2; exit 1
        fi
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

if [ "$APPLY" -eq 1 ]; then
    say "Done. Check:"
else
    say "Dry run only. Run again with --apply to make these changes, then check:"
fi
say "  claude plugin list      shows the five @$MARKETPLACE plugins enabled"
say "  ls -l $CLAUDE_DIR/CLAUDE.md $CLAUDE_DIR/rules"
say "  start a new session: /mx:bug, /warped:draft, /commander:install and /commander:lead are listed"
