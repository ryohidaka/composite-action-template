#!/usr/bin/env bash
# Turns a repository generated from this template into a standalone action repository:
# replaces the placeholders in README.md, AGENTS.md and action.yml, then removes template-only files.
#
# Run by .github/workflows/template-cleanup.yml from the repository root.
# Environment:
#   REPOSITORY         owner/name (optional). Defaults to GITHUB_REPOSITORY, which GitHub Actions
#                      sets and a workflow cannot override, so tests pass the name here.
#   DESCRIPTION        repository description (optional)
set -euo pipefail

REPOSITORY="${REPOSITORY:-${GITHUB_REPOSITORY:-}}"
: "${REPOSITORY:?REPOSITORY or GITHUB_REPOSITORY must be set to owner/name}"
DESCRIPTION="${DESCRIPTION:-}"

NAME="${REPOSITORY#*/}"
AUTHOR_ID="${REPOSITORY%%/*}"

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

# Escapes a value for use as the replacement in a sed `s/.../.../` command.
escape_sed() {
	printf '%s' "$1" | sed -e 's/[\/&]/\\&/g'
}

# Escapes a value for use inside a double-quoted YAML string.
escape_yaml() {
	local value="${1//\\/\\\\}"
	printf '%s' "${value//\"/\\\"}"
}

# Prints the file given as $1 with every placeholder replaced.
# $2 is the description to insert, already escaped for the file's format.
replace_placeholders() {
	sed -e "s/%NAME%/$(escape_sed "$NAME")/g" \
		-e "s/%AUTHOR%/$(escape_sed "$AUTHOR_ID")/g" \
		-e "s/%DESCRIPTION%/$(escape_sed "$2")/g" \
		-e "s/%DISPLAY_NAME%/$(escape_sed "$DISPLAY_NAME")/g" \
		-e "s/%NAME_SHORT%/$(escape_sed "$NAME_SHORT")/g" \
		"$1"
}

replace_placeholders templates/README.md "$DESCRIPTION" >README.md
replace_placeholders templates/AGENTS.md "$DESCRIPTION" >AGENTS.md
# action.yml quotes its values with double quotes.
replace_placeholders action.yml "$(escape_yaml "$DESCRIPTION")" >action.yml.tmp
mv action.yml.tmp action.yml

# Template-only files. Keep this list in sync with AGENTS.md and the check in
# .github/workflows/test-template.yml.
rm -rf \
	templates \
	LICENSE \
	CHANGELOG.md \
	.github/FUNDING.yml \
	.github/workflows/template-cleanup.yml \
	.github/workflows/test-template.yml \
	.github/scripts/template-cleanup.sh
