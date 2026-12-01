#!/bin/sh
# Build the evidence bundle for examples/git/report.md.
#
# The bundle holds one small git repository under repo/. Author,
# committer, dates and contents are fixed, and no user or system git
# config is read, so the three commits get the same ids on every
# machine. The ids are the ones report.md cites.
#
# Usage: sh examples/git/make-bundle.sh DIR
set -eu
dir=${1:?usage: sh examples/git/make-bundle.sh DIR}
if [ -e "$dir" ]; then
  echo "$dir already exists, pick a new directory" >&2
  exit 1
fi
mkdir -p "$dir/repo"
cd "$dir/repo"

GIT_CONFIG_NOSYSTEM=1
GIT_CONFIG_GLOBAL=/dev/null
GIT_AUTHOR_NAME="Example Agent"
GIT_AUTHOR_EMAIL="agent@example.com"
GIT_COMMITTER_NAME="Example Agent"
GIT_COMMITTER_EMAIL="agent@example.com"
export GIT_CONFIG_NOSYSTEM GIT_CONFIG_GLOBAL GIT_AUTHOR_NAME GIT_AUTHOR_EMAIL \
  GIT_COMMITTER_NAME GIT_COMMITTER_EMAIL

commit() {
  GIT_AUTHOR_DATE="$1 +0000" GIT_COMMITTER_DATE="$1 +0000" \
    git commit -q -m "$2"
}

git init -q
printf 'Retry service\n' > README.txt
git add README.txt
commit "2026-01-05T10:00:00" "Start the retry service"

mkdir src
printf 'max_retries = 3\n' > src/retry.conf
printf 'Retry service\n\nSee src/retry.conf for the budget.\n' > README.txt
git add README.txt src/retry.conf
commit "2026-01-05T11:00:00" "Add the retry budget"

mkdir docs
printf 'The retry budget is three attempts.\n' > docs/retry.md
git add docs/retry.md
commit "2026-01-05T12:00:00" "Document the retry budget"

git log --format='%h %s'
