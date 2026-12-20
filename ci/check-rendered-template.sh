#!/usr/bin/env sh

# The flavours are Copier templates, so their files can't be checked in place.
# Render one flavour into a fresh project and check it the way a generated
# project checks itself: its flake must evaluate and every `check-*` target in
# its own Makefile must pass inside its own Nix development shell.

set -o errexit
set -o xtrace

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
	echo "Usage: $0 PROJECT_TYPE [USES_GIT]"
	exit 1
fi

project_type="$1"
uses_git="${2:-false}"
project_name="rendered-template-check"

template_dir=$(pwd)
project_dir=$(mktemp -d)

cleanup() {
	rm -rf "$project_dir"
}
trap cleanup EXIT

# Without --vcs-ref=HEAD Copier renders the latest release tag, not the working tree.
copier copy --vcs-ref=HEAD --data project_type="$project_type" --data project_name="$project_name" --data uses_git="$uses_git" --defaults --force "$template_dir" "$project_dir"

cd "$project_dir"

# actionlint only finds workflows inside a Git repository, and Nix flakes only
# see files that Git tracks.
git init --quiet
git add --all

nix flake lock
git add flake.lock
nix flake check

if [ "$project_type" = "rust" ]; then
	# The Rust targets need a crate to check.
	nix develop -c cargo init --vcs none --name "$project_name"
	nix develop -c cargo generate-lockfile
	git add --all
fi

targets=$(grep -E -o '^check-[a-z0-9-]+:' Makefile | tr -d ':')
# shellcheck disable=SC2086 # Word splitting into one argument per target is intended.
nix develop -c make $targets
