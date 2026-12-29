# nim-webpki-roots
# Copyright (c) 2026 Status Research & Development GmbH
# Licensed under either of
#  * Apache License, version 2.0, ([LICENSE-APACHEv2](LICENSE-APACHEv2))
#  * MIT license ([LICENSE-MIT](LICENSE-MIT))
# at your option.
# This file may not be copied, modified, or distributed except according to
# those terms.

import std/[base64, sets, strutils, unittest]
import ../webpki_roots

const
  Begin = "-----BEGIN CERTIFICATE-----"
  End = "-----END CERTIFICATE-----"

proc isOneSequence(der: string): bool =
  ## A certificate is one DER sequence that fills the whole block. All
  ## certificates are long enough to need a length of two bytes.
  len(der) > 4 and der[0] == '\x30' and der[1] == '\x82' and
    4 + ord(der[2]) * 256 + ord(der[3]) == len(der)

suite "Mozilla's root certificates":
  test "every block holds one certificate, and none appears twice":
    var
      seen: HashSet[string]
      block64 = ""
      inside = false
    for line in splitLines(MozillaRootsPem):
      if line == Begin:
        check not inside
        inside = true
        block64 = ""
      elif line == End:
        check inside
        inside = false
        let der = decode(block64)
        check:
          isOneSequence(der)
          not seen.containsOrIncl(der)
      elif inside:
        block64.add line
    check:
      not inside
      # Far below the real number: this is about a cut or empty download.
      len(seen) > 50
