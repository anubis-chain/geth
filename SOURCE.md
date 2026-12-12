# Source provenance

The Anubis Chain project team supplied `geth_linux` and confirmed it as the official v1.1.0 mainnet executable. The [v1.1.0 release](https://github.com/anubis-chain/geth/releases/tag/v1.1.0) distributes those bytes as `geth`.

| Artifact | Value |
| --- | --- |
| Platform | Linux x86-64, statically linked ELF |
| Size | 112,216,520 bytes |
| SHA-256 | `1bd99170db948cbaa5578397c5c3f09feaacdffc4fd1ef248f49787f12c4d801` |

The executable contains the following Go build information.

```text
Command:  github.com/ethereum/go-ethereum/cmd/geth
Module:   github.com/ethereum/go-ethereum
Version:  v1.1.0+dirty
Revision: 7ffb2039c8395a2e4c3e2d16a4f16e3b02204f28
Time:     2026-12-10T10:00:29Z
Modified: true
Go:       go1.25.14
Target:   linux/amd64
```

The revision and timestamp identify the source checkout reported by the Go toolchain. The module suffix `+dirty` and `vcs.modified=true` record changes in that checkout at build time. The contents of those changes and reproducibility from the named commit have not been independently verified.

To request the corresponding Anubis Chain source for this published binary, email **anubis.chain@proton.me** with the full source revision and SHA-256 above. License terms are included in [COPYING](COPYING) and [COPYING.LESSER](COPYING.LESSER).
