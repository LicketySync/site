#!/usr/bin/env bash
# Says on the site that a version is out: writes it into config.toml, with the
# public keys that people check it with, and shows the pages about installing.
# Then build the site, look at it and push (README.md, "When a version is
# released"). The keys are needed once; they stay for the next version.
# Usage: ./release.sh VERSION [MINISIGN_KEY OPENPGP_FINGERPRINT]
#   as `sign_release.py fingerprints` in core prints them
set -euo pipefail
fail() { echo "release.sh: $*" >&2; exit 1; }
[ $# -eq 1 ] || [ $# -eq 3 ] || { sed -n '/^# Usage/,/^set/ { /^set/d; s/^# \{0,1\}//; p; }' "$0" >&2; exit 2; }
cd "$(dirname "$0")"
# Both end up in commands that people paste.
[[ $1 =~ ^[0-9]+\.[0-9]+\.[0-9]+(-(alpha|beta|rc)\.[0-9]+)?$ ]] || fail "not a version: $1"
if [ $# -eq 3 ]; then
  [[ $2 =~ ^RW[0-9A-Za-z+/]{54}$ ]] || fail "not minisign's Ed25519 key: $2"
  [[ $3 =~ ^([0-9A-F]{4}\ ){9}[0-9A-F]{4}$ ]] || fail "not an OpenPGP fingerprint in groups of four: $3"
  sed -i "s|^minisign_key = .*|minisign_key = \"$2\"|; s|^openpgp_fingerprint = .*|openpgp_fingerprint = \"$3\"|" config.toml
elif grep -qE '^(minisign_key|openpgp_fingerprint) = ""' config.toml; then
  fail "the first version needs the keys too"
fi
sed -i "s|^version = .*|version = \"$1\"|" config.toml
sed -i 's/In development; nothing to download yet\./In development; test versions for Linux./' config.toml content/_index.md
sed -i '/^draft = true$/d' content/installing-on-*.md
