#!/bin/sh
# Called by craft as `bump-version.sh <old> <new>`. The release job has no uv,
# so this also rewrites the version in uv.lock to keep `uv --locked` working.
set -eux

script_dir=$(dirname "$0")
cd "$script_dir/.."

NEW_VERSION="${2}"

replace() {
    sed -e "$1" "$2" > "$2.tmp"  # -i is non-portable
    mv "$2.tmp" "$2"
    grep -F "version = \"$NEW_VERSION\"" "$2"  # verify that replacement was successful
}

replace "s/^version = \".*\"/version = \"$NEW_VERSION\"/" pyproject.toml
replace "/^name = \"responses\"$/{n;s/^version = \".*\"/version = \"$NEW_VERSION\"/;}" uv.lock
