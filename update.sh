#!/usr/bin/env bash
# nim-webpki-roots
# Copyright (c) 2026 Status Research & Development GmbH
# Licensed under either of
#  * Apache License, version 2.0, ([LICENSE-APACHEv2](LICENSE-APACHEv2))
#  * MIT license ([LICENSE-MIT](LICENSE-MIT))
# at your option.
# This file may not be copied, modified, or distributed except according to
# those terms.
set -eu -o pipefail
cd -P -- "$(dirname -- "$0")"

if ! git diff --quiet -- . ':(exclude)update.sh'; then
  echo "Commit changes before updating!"
  exit 1
fi

cd webpki_roots

# Download the certificates and check them against the hash curl publishes
URL="https://curl.se/ca/cacert.pem"
curl -fsSLO "${URL}"
curl -fsSL "${URL}.sha256" | shasum -a 256 -c -

if git diff --quiet; then
  echo "This repository is already up to date"
  exit 2  # No changes
fi

git commit -a \
  -m "Bump cacerts to $(date +%Y-%m-%d)" \
  -m "- ${URL}"

echo "The repo has been updated with a commit recording the update."
echo "You can review the changes with 'git diff HEAD^' before pushing to a public repository."
