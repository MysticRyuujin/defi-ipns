# defi-ipns

> A curated collection of decentralized applications (dApps) and resources hosted on IPFS/IPNS

Pin the decentralized web. Keep dApps accessible, censorship-resistant, and always available.

## Quick Start

### Pin All Default Sites

```bash
./ipfspin.sh --all
```

### Pin Specific Sites

```bash
./ipfspin.sh /ipns/app.ens.eth /ipns/app.uniswap.org
```

---

## 🌐 Decentralized Apps (dApps)

### Core Infrastructure

| Address | Description | Category |
| ------- | ----------- | -------- |
| `/ipns/app.ens.eth` | ENS App - Ethereum Name Service | Identity |

### DeFi Protocols

| Address | Description | Category |
| ------- | ----------- | -------- |
| `/ipns/app.aave.com` | Aave - Lending Protocol | Lending |
| `/ipns/gnosis-auction.eth` | Gnosis Auction | DeFi |
| `/ipns/1inch.eth` | 1inch - DEX Aggregator | DeFi |
| `/ipns/cowswap.eth` | CoW Swap - MEV-protected DEX | DeFi |
| `/ipns/liber3.eth` | Liber3 - Web3 Tools | DeFi |

### Wallet & Security

| Address | Description | Category |
| ------- | ----------- | -------- |
| `/ipns/app.safe.eth` | Safe (Gnosis Safe) - Multisig Wallet | Wallet |
| `/ipns/justfuckinguselocalsafe.eth` | Just Fucking Use Local Safe | Wallet |
| `/ipns/localsafe.eth` | Local Safe - Offline Safe UI | Wallet |

### Governance & DAOs

| Address | Description | Category |
| ------- | ----------- | -------- |
| *(No currently verified IPNS addresses)* | | |

### Knowledge & Education

| Address | Description | Category |
| ------- | ----------- | -------- |
| `/ipns/vitalik.eth` | Vitalik Buterin's Blog | Blog |
| `/ipns/rekt.eth` | Rekt - DeFi Investigative Journalism | News |
| `/ipns/zkeducation.eth` | Zero Knowledge Education | Education |

---

## 🔗 Raw IPFS Hashes (Static)

> ⚠️ **Note:** These are static IPFS hashes that do not auto-update. Check the source for newer versions.

| Address | Description | Source |
| ------- | ----------- | ------ |
| `/ipfs/bafybeihcusewph7jkyiprczoiv7ozf4p3moxxjmioojlodxhrfj5uyctse` | Uniswap Interface | [Releases](https://github.com/Uniswap/interface/releases) |

---

## 🌪️ Tornado Cash (Privacy)

> For those who want to exercise their privacy rights and use an uncompromised Tornado Cash interface.

These are [verified](https://x.com/pcaversaccio/status/1861672186404065654), secure IPFS hashes of the Tornado Cash interface:

| Address |
| ------- |
| `/ipfs/bafybeicu2anhh7cxbeeakzqjfy3pisok2nakyiemm3jxd66ng35ib6y5ri` |
| `/ipfs/bafybeia7cu2axyyxsarmaemvlpdpofa4q23lzpltbl4jbrnfixdn573h4y` |
| `/ipfs/bafybeiduouhoquhndpzlqrhcfb7wt2jme7qdp4omldal3kulbx63dsrigq` |
| `/ipfs/bafybeiguelxw5aanwnhvaea5vjhknmcdmwvujne36wgabnkmcbt3563toa` |
| `/ipfs/bafybeiezldbnvyjgwevp4cdpu44xwsxxas56jz763jmicojsa6hm3l3rum` |

To pin Tornado Cash interfaces:

```bash
./ipfspin.sh --tornado
```

---

## 🖼️ NFT Collections

NFT collection data has been moved to the [`NFTs/`](./NFTs/) folder. These are not pinned by default.

To pin NFT collections:

```bash
./ipfspin.sh --nfts
```

See [NFTs/README.md](./NFTs/README.md) for available collections.

---

## `ipfspin.sh`

A flexible bash script for pinning IPFS/IPNS content to your local node or remote pinning services.

### Usage

```bash
# Pin all default dApps
./ipfspin.sh --all

# Pin specific addresses
./ipfspin.sh /ipns/app.ens.eth /ipns/app.uniswap.org

# Pin NFT collections (optional)
./ipfspin.sh --nfts

# Pin everything including NFTs
./ipfspin.sh --all --nfts
```

### Example Output

```bash
$ ./ipfspin.sh /ipns/app.uniswap.org
Pinning '/ipns/app.uniswap.org' to 'localhost'
{"Pins":["QmNtFv5eRseqwjnZWqZLVpE337abYCX2HgUmCVGSmFWGXd"]}
```

---

## Contributing

1. Fork this repository
2. Add your dApp or resource
3. Submit a pull request

### Guidelines

- Ensure the content is decentralized and accessible via IPFS/IPNS
- Provide accurate descriptions
- Test that the hash/address resolves correctly

---

## License

MIT
