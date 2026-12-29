# nim-webpki-roots
# Copyright (c) 2026 Status Research & Development GmbH
# Licensed under either of
#  * Apache License, version 2.0, ([LICENSE-APACHEv2](LICENSE-APACHEv2))
#  * MIT license ([LICENSE-MIT](LICENSE-MIT))
# at your option.
# This file may not be copied, modified, or distributed except according to
# those terms.

## Mozilla's root certificates, for programs that verify TLS servers.

const MozillaRootsPem* = staticRead("webpki_roots/cacert.pem")
  ## The certificates as PEM text, one `CERTIFICATE` block each.
  ##
  ## This is the file that curl extracts from Mozilla's certificate store and
  ## publishes at https://curl.se/docs/caextract.html, unchanged. It is under
  ## the Mozilla Public License 2.0.
