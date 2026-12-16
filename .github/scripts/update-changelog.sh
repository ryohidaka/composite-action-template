#!/usr/bin/env bash
# Adds a release entry to the top of CHANGELOG.md, below its title.
#
# Usage: .github/scripts/update-changelog.sh <entry-file>
# The entry file holds the release notes rendered by git-cliff, e.g.
#   git cliff --unreleased --tag v0.5.0 --strip all >notes.md
set -euo pipefail

entry_file="${1:?usage: $0 <entry-file>}"
changelog="CHANGELOG.md"
title="# Changelog"

entry=$(cat "$entry_file")

body=""
if [[ -f "$changelog" ]]; then
	# Everything after the title line and the blank line that follows it.
	body=$(tail -n +3 "$changelog")
fi

{
	printf '%s\n\n%s\n' "$title" "$entry"
	if [[ -n "$body" ]]; then
		printf '\n%s\n' "$body"
	fi
} >"$changelog.tmp"
mv "$changelog.tmp" "$changelog"
