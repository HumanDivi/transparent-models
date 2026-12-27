#!/usr/bin/env bash
# Copy every file in models.tsv into this repository's release TAG.
#
#   ./publish.sh TAG        (needs GH_TOKEN and GH_REPO, as in the Publish workflow)
#
# A file is uploaded only if its size and SHA-256 match models.tsv. Files already in the
# release are never replaced: they are downloaded again and checked instead.
set -euo pipefail

tag=$1
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

check() { # file sha256 size
  local size
  size=$(stat -c %s "$1")
  [ "$size" = "$3" ] || { echo "::error::$(basename "$1") is $size bytes, expected $3"; return 1; }
  echo "$2  $1" | sha256sum --check --quiet
}

gh release view "$tag" >/dev/null 2>&1 ||
  gh release create "$tag" --title "Model files $tag" --notes-file RELEASE_NOTES.md

existing=$(gh release view "$tag" --json assets --jq '.assets[].name')

while IFS=$'\t' read -r sha256 size name source <&3 || [ -n "$sha256" ]; do
  case $sha256 in '#'* | '') continue ;; esac
  if grep -qxF "$name" <<<"$existing"; then
    echo "$name: already published, checking it"
    gh release download "$tag" --pattern "$name" --dir "$work"
    check "$work/$name" "$sha256" "$size"
  else
    echo "$name: copying from $source"
    curl --fail --silent --show-error --location --proto '=https' --proto-redir '=https' --retry 3 --output "$work/$name" "$source"
    check "$work/$name" "$sha256" "$size"
    gh release upload "$tag" "$work/$name"
  fi
  echo "$name: OK"
  rm "$work/$name"
done 3< models.tsv
