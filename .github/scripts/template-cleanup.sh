#!/usr/bin/env bash
# Turns a repository generated from this template into a standalone action repository:
# replaces the placeholders in README.md and action.yml, then removes template-only files.
#
# Run by .github/workflows/template-cleanup.yml from the repository root.
# Environment:
#   GITHUB_REPOSITORY  owner/name (set by GitHub Actions)
#   DESCRIPTION        repository description (optional)
set -euo pipefail

: "${GITHUB_REPOSITORY:?GITHUB_REPOSITORY must be set to owner/name}"
DESCRIPTION="${DESCRIPTION:-}"

NAME="${GITHUB_REPOSITORY#*/}"
AUTHOR_ID="${GITHUB_REPOSITORY%%/*}"

# action-foo-bar -> NAME_SHORT=foo-bar, DISPLAY_NAME="Foo Bar"
if [[ "$NAME" == action-* ]]; then
	NAME_SHORT="${NAME#action-}"
	DISPLAY_NAME=$(echo "$NAME_SHORT" | sed -E 's/-/ /g' | awk '{for (i = 1; i <= NF; i++) $i = toupper(substr($i, 1, 1)) substr($i, 2)} 1')
else
	NAME_SHORT="$NAME"
	DISPLAY_NAME="$NAME"
fi

echo "NAME: $NAME"
echo "AUTHOR_ID: $AUTHOR_ID"
echo "DESCRIPTION: $DESCRIPTION"
echo "DISPLAY_NAME: $DISPLAY_NAME"
echo "NAME_SHORT: $NAME_SHORT"

# Prints the given file with every placeholder replaced.
replace_placeholders() {
	sed -e "s/%NAME%/$NAME/g" \
		-e "s/%AUTHOR%/$AUTHOR_ID/g" \
		-e "s/%DESCRIPTION%/$DESCRIPTION/g" \
		-e "s/%DISPLAY_NAME%/$DISPLAY_NAME/g" \
		-e "s/%NAME_SHORT%/$NAME_SHORT/g" \
		"$1"
}

replace_placeholders templates/README.md >README.md
replace_placeholders action.yml >action.yml.tmp
mv action.yml.tmp action.yml

# Template-only files. Keep this list in sync with AGENTS.md.
rm -rf \
	templates \
	LICENSE \
	CHANGELOG.md \
	.github/FUNDING.yml \
	.github/workflows/template-cleanup.yml \
	.github/scripts/template-cleanup.sh
