#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
read -r version base < neo/upstream
test "$(git rev-parse "refs/tags/$version^{commit}")" = "$base" || {
    echo "Tag mismatch for $version" >&2
    exit 1
}
git merge-base --is-ancestor "$base" HEAD
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export GIT_INDEX_FILE="$work/index"
git read-tree "$base"
while read -r sha subject; do
    test -n "$sha" || continue
    git merge-base --is-ancestor "$sha" HEAD
    git diff --binary --full-index --no-renames "$sha^" "$sha" -- . ':!neo' ':!AGENTS.md' ':!README.md' > "$work/change"
    before=$(git write-tree)
    git apply --cached --3way "$work/change" 2>"$work/error" || {
        cat "$work/error" >&2
        echo "Cannot apply $sha $subject" >&2
        exit 1
    }
    test "$before" != "$(git write-tree)" || {
        echo "Redundant patch: $sha $subject" >&2
        exit 1
    }
done < neo/patches
git diff --cached --exit-code --stat HEAD -- . ':!neo' ':!AGENTS.md' ':!README.md'
echo "Clash.Meta matches $version and the listed patches."
