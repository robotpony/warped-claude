#!/usr/bin/env bash
# Tests the commander plugin's commit-scope and screen-and-apps hooks by piping
# them hook JSON. The commands below are only ever text: none of them is run.
# Usage: bash plugins/commander/tests/test-hooks.sh
set -u
HOOKS=$(cd "$(dirname "$0")/../hooks" && pwd)
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
PASS=0; FAIL=0

# check <hook> <wanted: deny|ask|pass> <command> [folder]
check() {
    local out got
    out=$(jq -n --arg c "$3" --arg d "${4:-$TMP/repo}" '{tool_name:"Bash", cwd:$d, tool_input:{command:$c}}' | perl "$HOOKS/$1" 2>&1)
    if [ -z "$out" ]; then got=pass; else got=$(printf '%s' "$out" | jq -r '.hookSpecificOutput.permissionDecision' 2>/dev/null || echo "error: $out"); fi
    if [ "$got" = "$2" ]; then PASS=$((PASS + 1)); else FAIL=$((FAIL + 1)); printf 'FAIL %s: wanted %s, got %s\n  %s\n' "$1" "$2" "$got" "$3"; fi
}
scope() { check check-commit-scope.pl "$@"; }
screen() { check check-screen-apps.pl "$@"; }

# Repos: a plain one, one per in-progress state, and a linked worktree.
quiet_git() { git -C "$1" -c user.name=t -c user.email=t@example.com "${@:2}" >/dev/null 2>&1; }
for r in repo merge pick revert rebase squash; do
    mkdir "$TMP/$r"; git -C "$TMP/$r" init -q
    echo 1 > "$TMP/$r/f"; quiet_git "$TMP/$r" add f; quiet_git "$TMP/$r" commit -m one -- f
done
touch "$TMP/merge/.git/MERGE_HEAD" "$TMP/pick/.git/CHERRY_PICK_HEAD" "$TMP/revert/.git/REVERT_HEAD" "$TMP/squash/.git/SQUASH_MSG"
mkdir "$TMP/rebase/.git/rebase-merge"
quiet_git "$TMP/repo" worktree add "$TMP/tree" -b tree
touch "$(git -C "$TMP/tree" rev-parse --absolute-git-dir)/MERGE_HEAD"

# --- Commit scope: refused
while IFS= read -r c; do [ -z "$c" ] || scope deny "$c"; done <<'CASES'
git add -A
git add --all
git add -Av
git add .
git add ./
git add -- .
git add ..
git add *
git add '*'
git add ./*
git add :/
git add :/*
git add ':(top)'
git add -u
git add --update
git add -u .
git add -A .
git add . ':!secrets'
git add foo.txt .
git add -N .
git stage -A
cd sub && git add -A
git -C sub add .
git -c core.autocrlf=false add -A
git --no-pager add -A
/usr/bin/git add -A
X=1 git add -A
env X=1 git add -A
command git add -A
time git add -A
(cd sub; git add -A)
if true; then git add -A; fi
git status; git add -A && git commit -m "x" -- a
git add -A & wait
bash -c 'git add -A'
bash -lc "cd sub && git add ."
eval "git add -A"
echo $(git add -A)
F=.; git add $F
git commit -a
git commit -am
git commit -am "x"
git commit -am"x"
git commit --all -m x
git commit -qam x
git commit -a --amend --no-edit
git commit
git commit -m "x"
git commit -mx
git commit --message=x
git commit --message "x"
git commit -m "x" --
git commit -m "x" .
git commit . -m "x"
git commit -F msg.txt
git commit --amend
git commit --amend --no-edit
git commit --amend -m "x"
git commit --allow-empty -m "x"
git commit --no-verify -S -m "x"
git commit -m "x" && git push
git add a.txt && git commit -m "x"
git commit -m "x" 2>&1 | tail -3
git commit -m "x" > log.txt
git commit -m "fix: see a.txt -- b.txt"
git commit --fixup HEAD~1
CASES
scope deny $'git status\ngit add -A'
scope deny $'git commit -F - <<\'EOF\'\nA message -- a.txt\nEOF'
scope deny $'git commit -m "$(cat <<\'EOF\'\nA message (with "quotes" and \'ticks\')\n\nBody -- a.txt\nEOF\n)"'
scope deny $'# tidy up\ngit add \\\n  -A'
scope deny "cd $TMP/repo && git commit -m x" /
scope deny "git -C $TMP/repo commit -m x" "$TMP/merge"
scope deny "(cd $TMP/merge; git status); git commit -m x"

# --- Commit scope: let through
while IFS= read -r c; do [ -z "$c" ] || scope pass "$c"; done <<'CASES'
git status
git add a.txt
git add a.txt b/c.txt
git add docs/
git add 'docs/*.md'
git add .gitignore
git add ./a.txt
git add ../other/a.txt
git add -A docs/old
git add -u docs
git add -f a.txt
git add -n .
git add -p
git add --pathspec-from-file=list.txt
git add $FILES
git add -- "$f"
for f in a b; do git add "$f"; done
git diff --name-only | xargs git add
git commit a.txt -m "x"
git commit a.txt b.txt -m "x"
git commit -m "x" -- a.txt
git commit -m "x" a.txt
git commit -qm "x" -- a.txt
git commit -F msg.txt -- a.txt
git commit -F msg.txt a.txt
git commit --pathspec-from-file=list.txt -m "x"
git commit -m "x" --pathspec-from-file list.txt
git commit -m "x" --pathspec-from-file=- < list.txt
git -C sub commit a.txt -m "x"
git -C "sub dir" commit -m "x" -- a.txt
cd sub && git commit a.txt -m "x" && git push
git mv a b && git commit -m "x" -- a b
git rm a && git commit -m "x" -- a
git commit -m "x" $FILES
git commit -m "x" -- "${FILES[@]}"
git commit -m "x" -- $(git diff --name-only -- docs)
git commit $ARGS
git commit --amend --only -m "x"
git commit --amend -o --no-edit
git commit --amend --no-edit -- a.txt
git commit --allow-empty --only -m "x"
git commit --dry-run
git commit --help
git commit -m "never run git add -A" -- a.txt
git commit a.txt -m "Stops; git add . && git commit -am x"
git merge --no-ff --no-commit x && git commit -m "x"
git merge x || git commit --no-edit
git cherry-pick -n abc && git commit -m "x"
git revert --no-commit abc; git commit -m "x"
git apply --cached p.diff && git commit -m "x"
GIT_INDEX_FILE=/tmp/i git add -A
export GIT_INDEX_FILE=/tmp/i; git add -A; git commit -m "x"
mkdir t && cd t && git init -q && git add -A && git commit -qm "x"
cd "$DIR" && git commit -m "x"
git commit-tree abc -m "x"
git log --grep "git add -A"
git stash push -m "git add ."
git log -- add .
echo "git add -A"
echo 'git commit -m x'
echo git add -A
grep -rn 'git add -A' docs
# git add -A
ssh host 'git add -A'
git checkout commit .
npm run add . && git status
case "$x" in a) git add -A ;; esac
git add -A "unclosed
CASES
scope pass $'git commit a.txt -F - <<\'EOF\'\nNever git add -A\ngit add -A\ngit commit -m x\nEOF'
scope pass $'git commit -F - -- a.txt <<\'EOF\'\nIt\'s (half a paren\nEOF'
scope pass $'git commit -m "$(cat <<\'EOF\'\nStops `git add -A`, and it\'s \"quoted\"; git add .\nEOF\n)" -- a.txt'
scope pass $'cat > notes.md <<EOF\ngit add -A\nEOF'
scope pass $'cat <<-EOF\n\tgit add .\n\tEOF\necho done'
scope pass $'git commit a.txt \\\n  -m "x"'
for s in merge pick revert rebase squash; do
    scope pass 'git commit --no-edit' "$TMP/$s"
    scope pass "cd $TMP/$s && git commit -m x"
    scope pass "git -C $TMP/$s commit -m x"
    scope deny 'git add -A' "$TMP/$s"
done
scope pass 'git commit --no-edit' "$TMP/tree"
scope pass 'git commit -m x' "$TMP/not-a-folder"

# --- Screen and apps: ask
while IFS= read -r c; do [ -z "$c" ] || screen ask "$c"; done <<'CASES'
osascript -e 'tell application "System Events" to keystroke "v" using command down'
osascript -e 'tell application "System Events" to key code 36'
osascript -e 'tell application "System Events"' -e 'click button 1 of window 1 of process "X"' -e 'end tell'
osascript -e 'tell application "Safari" to activate'
osascript -e "tell application \"$APP\" to quit"
osascript -e 'quit app "Space Command"'
osascript -e 'tell application "System Events" to set frontmost of process "X" to true'
osascript -l JavaScript -e 'Application("Safari").activate()'
sleep 1 && /usr/bin/osascript -e 'tell app "X" to quit'
screencapture shot.png
screencapture -x -l 123 shot.png
/usr/sbin/screencapture -x shot.png
timeout 5 screencapture -x shot.png
(sleep 2; screencapture -x shot.png) &
killall "Space Command"
killall Finder
killall -9 Dock
killall safari
pkill -x SpaceCommand
pkill -f "Space Command.app"
pkill -f /Applications/Foo.app/Contents/MacOS/foo
pkill -9 -f .build/debug/SpaceCommand
NAME=SpaceCommand; pkill "$NAME"
security find-generic-password -s x -w
security find-internet-password -s x
security add-generic-password -s x -a y -w z
security delete-generic-password -s x
security dump-keychain
security unlock-keychain login.keychain
security -q find-generic-password -s x
TOKEN=$(security find-generic-password -s x -w)
security export -k login.keychain
security import cert.p12
security -i
open -a Safari
open -a "Visual Studio Code" file.md
open -na "Space Command" --args x
open -g -a Preview shot.png
open -a "Google Chrome"
open -b com.apple.Safari https://example.com
open dist/MyApp.app
open "dist/My App.app/"
open "$BUILD/MyApp.app"
make build && open build/MyApp.app
bash -c 'open -a Safari'
CASES
echo 'tell application "X" to quit' > "$TMP/repo/quit.applescript"
screen ask 'osascript quit.applescript'
screen ask $'osascript <<\'EOF\'\ntell application "System Events"\n  keystroke "a"\nend tell\nEOF'
screen ask $'make\nopen -a Safari'

# --- Screen and apps: pass
while IFS= read -r c; do [ -z "$c" ] || screen pass "$c"; done <<'CASES'
open -a "Google Chrome" docs/design/mocks/a.html
open -a "Google Chrome" http://127.0.0.1:1313/
open -a 'Google Chrome' "file:///x/a.html?theme=light"
open -a "/Applications/Google Chrome.app" a.html
open -a Google\ Chrome a.html b.html
open -na "Google Chrome" --args --new-window http://127.0.0.1:1315
open -b com.google.Chrome a.html
open https://example.com
open docs/design/mocks/index.html
open a.pdf
open .
code -r PLAN.md
code -r --diff old.md new.md
kill 1234
kill -9 1234
kill "$PID"
kill $(lsof -ti tcp:1313)
lsof -ti tcp:1313 | xargs kill
pkill -P 1234
pkill -f "hugo server"
pkill -f "$TMP/server"
pkill -f "$SERVER"
killall hugo
killall -0 Finder
pgrep -x Finder
osascript -e 'tell application "Music" to get name of current track'
osascript -e 'display notification "Done"'
osascript -e 'id of application "Safari"'
security list-keychains
security find-identity -v -p codesigning
security find-certificate -c 'Developer ID Application' -p
security cms -D -i profile.mobileprovision
security help
command -v screencapture
which screencapture osascript
man security
echo "screencapture x.png"
grep -rn 'open -a' docs
git commit a.md -m "Asks before open -a Safari; killall Finder"
npm audit security
ls open
# screencapture x.png
case "$x" in a) screencapture x.png ;; esac
CASES
screen pass $'cat > t.sh <<\'EOF\'\nscreencapture x.png\nkillall Finder\nEOF'

# --- Odd input: no output, exit 0
for h in check-commit-scope.pl check-screen-apps.pl; do
    for i in '' 'git add -A open' '{}' '{"tool_input":{"command":null}}' '{"tool_input":"git add -A; open -a X"}' '{"tool_input":{"command":["git add -A"]}}'; do
        if out=$(printf '%s' "$i" | perl "$HOOKS/$h" 2>&1) && [ -z "$out" ]; then PASS=$((PASS + 1)); else FAIL=$((FAIL + 1)); echo "FAIL $h on input: $i: $out"; fi
    done
done

echo "$PASS passed, $FAIL failed"
[ "$FAIL" -eq 0 ]
