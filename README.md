# Anubis Chain Geth

[![Verify release artifact](https://github.com/anubis-chain/geth/actions/workflows/verify-binary.yml/badge.svg)](https://github.com/anubis-chain/geth/actions/workflows/verify-binary.yml)
[![License: GPL-3.0](https://img.shields.io/badge/license-GPL--3.0-blue.svg)](COPYING)

Anubis Chain's mainnet execution client for Linux x86-64. The Anubis Chain project team supplied **v1.1.0** for the Osaka and Mendel hard forks, scheduled together for **12 December 2026 at 01:00 UTC (09:00 Singapore / Hong Kong time)**. [Download v1.1.0](https://github.com/anubis-chain/geth/releases/tag/v1.1.0).

Check the full **Git Commit** as well as the version. Early testnet builds also reported `1.1.0`. The mainnet release identifies itself with commit `7ffb2039c8395a2e4c3e2d16a4f16e3b02204f28`.

## Download and verify

On Linux x86-64, download the release into a fresh directory. These commands keep the running client in place while you check its replacement.

```sh
staging_dir=$(mktemp -d ./geth-v1.1.0.XXXXXX) &&
  cd "$staging_dir" &&
  curl -fL -o geth https://github.com/anubis-chain/geth/releases/download/v1.1.0/geth &&
  curl -fL -o SHA256SUMS https://github.com/anubis-chain/geth/releases/download/v1.1.0/SHA256SUMS &&
  sha256sum --check SHA256SUMS &&
  chmod +x geth &&
  ./geth version
```

| Check | Expected value |
| --- | --- |
| SHA-256 of `geth` | `1bd99170db948cbaa5578397c5c3f09feaacdffc4fd1ef248f49787f12c4d801` |
| Client version | `1.1.0` |
| Git commit | `7ffb2039c8395a2e4c3e2d16a4f16e3b02204f28` |

If you use Git, clone this release and run the download helper. The executable comes from the release assets. The repository includes a pinned checksum.

```sh
git clone --depth 1 --branch v1.1.0 https://github.com/anubis-chain/geth.git geth-v1.1.0 &&
  cd geth-v1.1.0 &&
  ./download-geth.sh &&
  sha256sum --check checksums/SHA256SUMS &&
  ./geth version
```

## Upgrade an existing mainnet node

1. Download and verify the new client as above. Identify the executable path, service account, startup arguments and data directory used by your current service.
2. Stop the node cleanly and preserve a compatible backup. Replace the service's executable with the verified `geth` and ensure the service account can run it.
3. Restart the service with its existing configuration, arguments and data directory. The project upgrade notice calls for reusing the existing chain data.
4. Check your local RPC with `web3_clientVersion`. The result should begin with `Geth/v1.1.0-7ffb2039`. Confirm the chain ID and check that the node follows new mainnet blocks at the same heights and hashes as an independent mainnet node.

This update applies to validators, RPC servers and other self-hosted mainnet nodes. Wallet users do not need to migrate assets or change network settings. Previous builds are available in the [release history](https://github.com/anubis-chain/geth/releases).

## Network

| Item | Value |
| --- | --- |
| Chain ID | `6714` (`0x1a3a`) |
| Explorer | [AnubisScan](https://anubisscan.io/) |
| Public RPC | `https://rpc.anubispace.org` |

The public RPC is useful for comparison and light queries. Run your own node for production workloads that require independent verification or sustained RPC capacity.

## Start a new mainnet full node

For a new node, run the following example from the directory containing the verified executable. Choose a persistent data directory for the node.

```bash
./geth \
  --datadir ./geth-data \
  --mainnet \
  --miner.gasprice 12000000000 \
  --http \
  --http.addr 127.0.0.1 \
  --http.vhosts "*" \
  --http.api eth,net,web3 \
  --ws \
  --ws.addr 127.0.0.1 \
  --ws.origins "*" \
  --ws.api eth,net,web3 \
  --syncmode full
```

Local RPC endpoints:

- HTTP: `http://127.0.0.1:8545`
- WebSocket: `ws://127.0.0.1:8546`

The wildcard host and origin settings above are acceptable only while both listeners remain bound to loopback (`127.0.0.1`). Never combine them with a public bind address.

The `12 gwei` gas-price value was checked against the public RPC on 2026-09-17. Re-check current network conditions before operating a validator or transaction-sending service.

## Confirm the network

After startup, check which client the local RPC is serving.

```sh
curl -sS -H "Content-Type: application/json" \
  --data '{"jsonrpc":"2.0","method":"web3_clientVersion","params":[],"id":1}' \
  http://127.0.0.1:8545
```

Check the local node's chain ID.

```bash
curl -sS \
  -H "Content-Type: application/json" \
  --data '{"jsonrpc":"2.0","method":"eth_chainId","params":[],"id":1}' \
  http://127.0.0.1:8545
```

Expected result: `0x1a3a`.

Check synchronization status:

```bash
curl -sS \
  -H "Content-Type: application/json" \
  --data '{"jsonrpc":"2.0","method":"eth_syncing","params":[],"id":1}' \
  http://127.0.0.1:8545
```

## Security

- Keep HTTP and WebSocket RPC bound to `127.0.0.1` unless you have explicit firewall, authentication, TLS, and reverse-proxy controls.
- Do not expose administrative, account-management, personal, or debug namespaces publicly.
- Run the process as a dedicated unprivileged operating-system user.
- Protect the data directory, keystore, validator credentials, and backups.

See [SECURITY.md](SECURITY.md) for vulnerability reporting and operational guidance.

## Source and license

Build metadata and source-request information are recorded in [SOURCE.md](SOURCE.md) and [VERSION](VERSION). The client is distributed under the terms in [COPYING](COPYING) and [COPYING.LESSER](COPYING.LESSER).
