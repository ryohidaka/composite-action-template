#!/usr/bin/env bash
# Adds the entry for the given version to the top of CHANGELOG.md, below its title.
# The entry lists the commits since the latest tag, rendered with cliff.toml.
#
# Usage: .github/scripts/update-changelog.sh <version>   (e.g. v0.5.0)
set -euo pipefail

version="${1:?usage: $0 <version>}"
changelog="CHANGELOG.md"
title="# Changelog"

entry=$(git cliff --unreleased --tag "$version" --strip all)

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
