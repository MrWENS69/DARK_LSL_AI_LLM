#!/bin/bash
# Publishes the zips of one platform to the GitHub release of $TAG as soon as
# that platform is built: creates the release when no other platform did it
# yet, uploads the zips, then rewrites SHA256SUMS.txt from every zip on the
# release and the notes, with a line naming the platforms still being built.
#
# The release workflow runs it once per platform (Linux, Windows, macOS), and
# two of them may run at the same time. Each one repeats its last step until
# the zips it summed are still the zips on the release (same names, sizes and
# upload times), so the job that writes last always leaves a SHA256SUMS.txt
# that covers every zip: lslcheck refuses a binary whose checksum is missing.
#
# Usage: TAG=v1.6.0 GH_REPO=owner/repo GH_TOKEN=... bash .github/publish-release.sh DIR
# where DIR holds the zips of the platform.
set -euo pipefail
dir="$1"
version="${TAG#v}"
work=$(mktemp -d)

label() {
   case "$1" in
      linux64) echo "Linux x64" ;;
      win64) echo "Windows x64" ;;
      macos-arm64) echo "macOS Apple Silicon" ;;
      macos-x64) echo "macOS Intel" ;;
   esac
}

# the zips on the release, one "name size upload-time" line each, sorted
snapshot() {
   gh release view "$TAG" --json assets \
      --jq '.assets[] | select(.name | test("^lslint_.*\\.zip$")) | "\(.name) \(.size) \(.updatedAt)"' | sort
}

# the notes for the zips listed in $work/zips: the platforms still being built,
# the ChangeLog entry, then the list of pull requests GitHub generates
write_notes() {
   local missing="" p
   for p in linux64 win64 macos-arm64 macos-x64; do
      grep -q "^lslint_${TAG}_${p}\.zip " "$work/zips" || missing="$missing, $(label "$p")"
   done
   {
      if [ -n "$missing" ]; then
         echo "> Still being built: ${missing#, }. Each platform's zip is attached as soon as it is built, and SHA256SUMS.txt then lists it too. Until then, lslcheck on that platform keeps the binary it has."
         echo
      fi
      sh .github/release-notes.sh "$version"
      echo
      gh api "repos/$GH_REPO/releases/generate-notes" -f tag_name="$TAG" --jq .body
   } > "$work/notes.md"
}

if ! gh release view "$TAG" > /dev/null 2>&1; then
   : > "$work/zips"
   write_notes
   gh release create "$TAG" --verify-tag --title "$TAG" --notes-file "$work/notes.md" ||
      gh release view "$TAG" > /dev/null    # another platform created it meanwhile
fi

gh release upload "$TAG" "$dir"/*.zip --clobber

for attempt in 1 2 3 4 5 6 7 8; do
   snapshot > "$work/zips"
   rm -rf "$work/sums"
   mkdir "$work/sums"
   gh release download "$TAG" --pattern 'lslint_*.zip' --dir "$work/sums"
   (cd "$work/sums" && cut -d' ' -f1 "$work/zips" | xargs sha256sum) > "$work/SHA256SUMS.txt"
   write_notes
   gh release upload "$TAG" "$work/SHA256SUMS.txt" --clobber
   gh release edit "$TAG" --notes-file "$work/notes.md"
   if [ "$(snapshot)" = "$(cat "$work/zips")" ]; then
      cat "$work/SHA256SUMS.txt"
      exit 0
   fi
   echo "attempt $attempt: the zips on the release changed while they were summed, again"
done
echo "::error::the zips on the release kept changing, SHA256SUMS.txt may be incomplete: re-run this job"
exit 1
