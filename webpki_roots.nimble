mode = ScriptMode.Verbose

packageName   = "webpki_roots"
version       = "0.1.0"
author        = "Status Research & Development GmbH"
description   = "Mozilla's root certificates as PEM"
license       = "MIT or Apache License 2.0 (code), MPL 2.0 (certificates)"
skipDirs      = @["tests"]
skipFiles     = @["update.sh"]

requires "nim >= 2.0.8"

let nimc = getEnv("NIMC", "nim") # Which nim compiler to use
let lang = getEnv("NIMLANG", "c") # Which backend (c/cpp/js)
let flags = getEnv("NIMFLAGS", "") # Extra flags for the compiler

task test, "Run all tests":
  exec nimc & " " & lang & " --styleCheck:usages --styleCheck:error" &
    " --skipParentCfg --skipUserCfg --outdir:build --nimcache:build/nimcache " &
    flags & " -r tests/test_webpki_roots"
