#!/usr/bin/env bash
# Prints the commit message the bump workflow writes for a formula update.
# It lives here, not inline in bump.yml, so commit-lint.yaml can lint the exact
# message on every pull request: the real commit only exists after a release,
# when a failure blocks the formula update (it did, for agenc v0.17.0).
#
# Usage: bump-commit-message.sh <formula> <tag> <app-slug> <bot-user-id>
set -euo pipefail
name=$1 tag=$2 slug=$3 bot_id=$4
bot="${slug}[bot]"
printf 'chore(%s): update to %s\n\nSigned-off-by: %s <%s+%s@users.noreply.github.com>\n' \
  "$name" "$tag" "$bot" "$bot_id" "$bot"
