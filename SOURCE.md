# Source provenance

The [v1.1.2 release](https://github.com/anubis-chain/geth/releases/tag/v1.1.2) distributes the Linux x86-64 executable from the Prelude mainnet upgrade as `geth`. Its SHA-256 matches the digest published for `geth_linux` in the upgrade announcement.

| Artifact | Value |
| --- | --- |
| Platform | Linux x86-64, statically linked ELF |
| Size | 112,235,016 bytes |
| SHA-256 | `32c3035ea0eeb5a2cf3c0e17421098112c45aef586a007afb67652b45df190e0` |

The executable contains the following Go build information.

```text
Command:  github.com/ethereum/go-ethereum/cmd/geth
Module:   github.com/ethereum/go-ethereum
Version:  v1.1.2+dirty
Revision: c7127f929537a5a2e02ab973a247fd46f430a1f9
Time:     2026-12-12T16:11:42Z
Modified: true
Go:       go1.25.14
Target:   linux/amd64
```

The revision and timestamp identify the source checkout reported by the Go toolchain. The module suffix `+dirty` and `vcs.modified=true` record changes in that checkout at build time. The contents of those changes and reproducibility from the named commit have not been independently verified.

To request the corresponding Anubis Chain source for this published binary, email **anubis.chain@proton.me** with the full source revision and SHA-256 above. License terms are included in [COPYING](COPYING) and [COPYING.LESSER](COPYING.LESSER).
