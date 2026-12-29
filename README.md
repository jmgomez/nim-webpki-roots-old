# nim-webpki-roots

Mozilla's root certificates, for Nim programs that verify TLS servers.

The package holds one file, [`webpki_roots/cacert.pem`](webpki_roots/cacert.pem),
and a constant with its text. It has no dependencies. The file is the one that
curl extracts from Mozilla's certificate store and publishes at
<https://curl.se/docs/caextract.html>, unchanged.

## Usage

```nim
requires "webpki_roots"
```

```nim
import webpki_roots

echo MozillaRootsPem # PEM text, one `CERTIFICATE` block per root
```

The list is part of the compiled program. A program gets a newer list when it is
built with a newer version of this package.

## Updating the list

[`update-cacert.yaml`](.github/workflows/update-cacert.yaml) runs every day. When
curl publishes a new list, it opens a pull request and merges it once CI passes.
[`update.sh`](update.sh) does the first part by hand: it downloads the list,
checks it against the hash that curl publishes, and commits it.

The workflow needs these settings in the repository:

- a deploy key with write access, with its private half in the secret `DEPLOY_KEY`;
- "Allow GitHub Actions to create and approve pull requests";
- "Allow auto-merge", and a rule for `master` that requires the CI check.

## License

The code is licensed under either of [Apache License, Version 2.0](LICENSE-APACHEv2)
or [MIT license](LICENSE-MIT) at your option. `webpki_roots/cacert.pem` is under the
[Mozilla Public License 2.0](https://mozilla.org/MPL/2.0/).
