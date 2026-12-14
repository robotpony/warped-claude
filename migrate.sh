#!/usr/bin/env bash
# Moves the old warped-claude repo out of ~/.claude, then installs the
# plugins and symlinks with install.sh. For a machine where ~/.claude is
# still a clone of robotpony/warped-claude.
#
# Dry run by default: prints every move and changes nothing. Pass --apply
# to act.
#
# It moves only the old repo's tracked files (git ls-files) and its .git
# into ~/.claude-repo-<date>/, keeping their paths. Everything else in
# ~/.claude stays where it is: settings.json, projects/, plugins/ and the
# rest of Claude Code's own state are never touched.
#
# Refuses if ~/.claude has uncommitted changes or unpushed commits.

set -euo pipefail

GITHUB_REPO=robotpony/warped-claude
REPO_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)
CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
DATE=$(date +%Y-%m-%d)
DEST="$(dirname "$CLAUDE_DIR")/.claude-repo-$DATE"
# Never moved, even if the old repo somehow tracks them.
KEEP_RE='^(settings\.json|settings\.local\.json|\.credentials\.json|projects/|plugins/|history\.jsonl)'

APPLY=0
usage() {
    cat <<EOF
Usage: migrate.sh [--apply]

  --apply    move the old repo aside and run install.sh --apply
             (without it, only print what would happen)
EOF
}
while [ $# -gt 0 ]; do
    case "$1" in
        --apply) APPLY=1 ;;
        -h|--help) usage; exit 0 ;;
        *) echo "migrate.sh: unknown option: $1" >&2; usage >&2; exit 2 ;;
    esac
    shift
done

say() { printf '%s\n' "$*"; }
die() { printf 'migrate.sh: %s\n' "$*" >&2; exit 1; }
g() { git --no-optional-locks -C "$CLAUDE_DIR" "$@"; }

if [ "$APPLY" -eq 1 ]; then say "Migrating $CLAUDE_DIR (applying changes)"
else say "Migrating $CLAUDE_DIR (dry run: nothing changes; pass --apply to act)"; fi
say "  new repo: $REPO_DIR"
say "  old repo moves to: $DEST"
say ""

# 1. Checks ------------------------------------------------------------------
say "Checks"
command -v git >/dev/null 2>&1 || die "needs git on PATH"
[ -x "$REPO_DIR/install.sh" ] || die "no install.sh beside this script ($REPO_DIR)"
[ -d "$CLAUDE_DIR/.git" ] || die "$CLAUDE_DIR has no .git: nothing to migrate (run install.sh instead)"
case "$REPO_DIR/" in
    "$(cd "$CLAUDE_DIR" && pwd -P)/"*) die "run this from a clone outside $CLAUDE_DIR, not from inside it" ;;
esac

problems=()
origin=$(g remote get-url origin 2>/dev/null || true)
case "$origin" in
    *"$GITHUB_REPO"|*"$GITHUB_REPO.git"|*"$GITHUB_REPO/") say "  ok: origin is $origin" ;;
    *) problems+=("origin is '${origin:-none}', not $GITHUB_REPO") ;;
esac

dirty=$(g status --porcelain --untracked-files=no)
if [ -n "$dirty" ]; then
    problems+=("uncommitted changes to tracked files:")
    while IFS= read -r line; do problems+=("    $line"); done <<<"$dirty"
else
    say "  ok: no uncommitted changes to tracked files"
fi

unpushed=0
while IFS=' ' read -r branch upstream; do
    if [ -z "$upstream" ]; then
        unpushed=1
        problems+=("branch $branch has no upstream (push it, or delete it if it's not needed)")
        continue
    fi
    ahead=$(g rev-list --count "$upstream..$branch")
    if [ "$ahead" -gt 0 ]; then
        unpushed=1
        problems+=("branch $branch has $ahead unpushed commit(s) (ahead of $upstream)")
    fi
done < <(g for-each-ref --format='%(refname:short) %(upstream:short)' refs/heads)
[ "$unpushed" -eq 1 ] || say "  ok: every branch is pushed"

stashes=$(g stash list | wc -l | tr -d ' ')
[ "$stashes" -eq 0 ] || problems+=("$stashes stash(es): apply and commit, or drop them")

untracked=$(g ls-files --others --exclude-standard)
if [ -n "$untracked" ]; then
    say "  note: untracked files (not in the repo) stay in $CLAUDE_DIR:"
    while IFS= read -r line; do say "    $line"; done <<<"$untracked"
fi

[ ! -e "$DEST" ] || problems+=("$DEST already exists (move it, or run on another day)")

if [ "${#problems[@]}" -gt 0 ]; then
    say ""
    say "Stopped. Fix these first:"
    for p in "${problems[@]}"; do say "  $p"; done
    exit 1
fi
say ""

# 2. The moves ---------------------------------------------------------------
FILES=()
SKIPPED=()
while IFS= read -r -d '' f; do
    if [[ "$f" =~ $KEEP_RE ]]; then SKIPPED+=("$f"); else FILES+=("$f"); fi
done < <(g ls-files -z)

say "Moves (${#FILES[@]} tracked files, then .git) into $DEST"
for f in "${FILES[@]}"; do say "  $f"; done
say "  .git"
for f in "${SKIPPED[@]+"${SKIPPED[@]}"}"; do say "  kept in place (runtime state): $f"; done
say "  then remove the folders this leaves empty"
say ""

say "Left alone: settings.json, projects/, plugins/ and the rest of $CLAUDE_DIR"
if [ -f "$CLAUDE_DIR/settings.json" ] && grep -q 'skills/commander/hooks/check-commit-message.sh' "$CLAUDE_DIR/settings.json"; then
    say "  note: settings.json still runs the commit hook from $CLAUDE_DIR/skills/commander/hooks/,"
    say "        which this moves away. Remove that PreToolUse entry by hand: the commander plugin"
    say "        runs the hook now. This script doesn't edit settings.json."
fi
say ""

ROLLBACK=$(cat <<EOF
Rollback (puts the old repo back):
  rm "$CLAUDE_DIR/CLAUDE.md" "$CLAUDE_DIR/rules"    # the symlinks install.sh made
  cp -Rp "$DEST/." "$CLAUDE_DIR/"
  git -C "$CLAUDE_DIR" status    # should be clean; then rm -rf "$DEST"
  for p in warped mx vault eat commander; do claude plugin uninstall "\$p@warped-claude"; done
  claude plugin marketplace remove warped-claude
EOF
)

CHECKS=$(cat <<EOF
Checks:
  claude plugin list         the five @warped-claude plugins and space-command@space-command, enabled
  ls -l "$CLAUDE_DIR/CLAUDE.md"   a symlink into $REPO_DIR/home/
  test -d "$CLAUDE_DIR/.git" || echo "no .git: good"
  the commit hook denies a Claude trailer (prints "permissionDecision": "deny"):
    jq -n '{tool_input:{command:"git commit -m \"x\n\nCo-Authored-By: Claude <noreply@anthropic.com>\""}}' \\
      | sh "$REPO_DIR/plugins/commander/hooks/check-commit-message.sh"
  a new session lists /mx:bug, /warped:draft, /commander:install and /commander:lead
EOF
)

if [ "$APPLY" -eq 0 ]; then
    say "install.sh would then run with --apply. Its dry run, as things stand now"
    say "(the links step runs for real once .git has moved):"
    "$REPO_DIR/install.sh" | sed 's/^/  | /'
    say ""
    say "$CHECKS"
    say ""
    say "$ROLLBACK"
    say ""
    say "Dry run only. Run again with --apply to move the files and install."
    exit 0
fi

trap 'say ""; say "migrate.sh stopped partway. What has moved is in $DEST."; say "$ROLLBACK"' ERR

mkdir -p "$DEST"
for f in "${FILES[@]}"; do
    mkdir -p "$DEST/$(dirname "$f")"
    mv "$CLAUDE_DIR/$f" "$DEST/$f"
done
mv "$CLAUDE_DIR/.git" "$DEST/.git"
# Remove folders the moves left empty, deepest first; ones holding runtime
# state (skills/synced/, say) aren't empty and stay.
for f in "${FILES[@]}"; do
    d=$(dirname "$f")
    while [ "$d" != "." ]; do printf '%s\n' "$d"; d=$(dirname "$d"); done
done | sort -ru | while IFS= read -r d; do
    rmdir "$CLAUDE_DIR/$d" 2>/dev/null || true
done
say "Moved ${#FILES[@]} files and .git to $DEST"
say ""

say "Running install.sh --apply"
"$REPO_DIR/install.sh" --apply
trap - ERR
say ""
say "$CHECKS"
say ""
say "$ROLLBACK"
