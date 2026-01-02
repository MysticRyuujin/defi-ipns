#!/bin/bash
#
# ipfspin.sh - Pin IPFS/IPNS content to your local node
#
# Usage:
#   ./ipfspin.sh --all              Pin all default dApps
#   ./ipfspin.sh --nfts             Pin NFT collections only
#   ./ipfspin.sh --all --nfts       Pin everything
#   ./ipfspin.sh <hash> [<hash>...] Pin specific hashes
#

set -e

# Configuration
IPFS_SERVERS=("localhost")
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Default dApps to pin (real-world decentralized apps)
# All entries validated as of 2026-01-02
DEFAULT_PINS=(
    # Core Infrastructure
    "/ipns/app.ens.eth"
    # Uniswap (static hash - no working IPNS, check https://github.com/Uniswap/interface/releases for updates)
    "/ipfs/bafybeihcusewph7jkyiprczoiv7ozf4p3moxxjmioojlodxhrfj5uyctse"
    # DeFi Protocols
    "/ipns/app.aave.com"
    "/ipns/gnosis-auction.eth"
    "/ipns/1inch.eth"
    "/ipns/cowswap.eth"
    "/ipns/liber3.eth"
    # Wallet & Security
    "/ipns/app.safe.eth"
    "/ipns/justfuckinguselocalsafe.eth"
    "/ipns/localsafe.eth"
    # Knowledge & Education
    "/ipns/vitalik.eth"
    "/ipns/rekt.eth"
    "/ipns/zkeducation.eth"
)

# NFT collections (not pinned by default)
NFT_PINS=(
    # BAYC
    "/ipfs/Qme57kZ2VuVzcj5sC3tVHFgyyEgBTmAnyTK45YVNxKf6hi"
    "/ipfs/QmQ6VgRFiVTdKbiebxGvhW3Wa3Lkhpe6SkWBPjGnPkTttS"
    # mfers
    "/ipfs/QmWiQE65tmpYzcokCheQmng2DCM33DEhjXcPB6PanwpAZo"
    # Animetas
    "/ipfs/QmQobwx36WXzNNWmFVvwNe4PgXfNMb1aQaPf9MB4xVYiLX"
    "/ipfs/QmbfuMdX9qiMmKVcDiWmQHYg6sk5yfmoAh7fYbQcvWd9gd"
    # CryptoPunks
    "/ipfs/QmdauFpNcaqD4cJ3gKmMwikrUa5THUkV2t1mFUifUhdWir"
)

# Tornado Cash - Privacy tools (not pinned by default)
# For those who want to exercise their privacy rights
# https://x.com/pcaversaccio/status/1861672186404065654
TORNADO_PINS=(
    "/ipfs/bafybeicu2anhh7cxbeeakzqjfy3pisok2nakyiemm3jxd66ng35ib6y5ri"
    "/ipfs/bafybeia7cu2axyyxsarmaemvlpdpofa4q23lzpltbl4jbrnfixdn573h4y"
    "/ipfs/bafybeiduouhoquhndpzlqrhcfb7wt2jme7qdp4omldal3kulbx63dsrigq"
    "/ipfs/bafybeiguelxw5aanwnhvaea5vjhknmcdmwvujne36wgabnkmcbt3563toa"
    "/ipfs/bafybeiezldbnvyjgwevp4cdpu44xwsxxas56jz763jmicojsa6hm3l3rum"
)

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Print colored output
print_info() { echo -e "${BLUE}ℹ${NC} $1"; }
print_success() { echo -e "${GREEN}✓${NC} $1"; }
print_warning() { echo -e "${YELLOW}⚠${NC} $1"; }
print_error() { echo -e "${RED}✗${NC} $1"; }

# Pin a single hash to all configured servers
pin_hash() {
    local hash="$1"
    for server in "${IPFS_SERVERS[@]}"; do
        print_info "Pinning '${hash}' to '${server}'..."
        if result=$(curl -s -X POST "http://${server}:5001/api/v0/pin/add?arg=${hash}" 2>&1); then
            if echo "$result" | grep -q "Pins"; then
                print_success "Pinned: ${hash}"
            else
                print_error "Failed to pin ${hash}: ${result}"
            fi
        else
            print_error "Connection failed to ${server}"
        fi
    done
}

# Show usage
show_usage() {
    echo "Usage: $0 [OPTIONS] [HASH...]"
    echo ""
    echo "Options:"
    echo "  --all      Pin all default dApps"
    echo "  --nfts     Pin NFT collections"
    echo "  --tornado  Pin Tornado Cash interfaces"
    echo "  --list     List all available pins"
    echo "  --help     Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0 --all                    # Pin all default dApps"
    echo "  $0 --nfts                   # Pin NFT collections only"
    echo "  $0 --tornado                # Pin Tornado Cash interfaces"
    echo "  $0 --all --nfts             # Pin everything"
    echo "  $0 /ipns/app.ens.eth        # Pin specific hash"
}

# List available pins
list_pins() {
    echo ""
    echo "=== Default dApps ==="
    for pin in "${DEFAULT_PINS[@]}"; do
        echo "  $pin"
    done
    echo ""
    echo "=== NFT Collections (--nfts) ==="
    for pin in "${NFT_PINS[@]}"; do
        echo "  $pin"
    done
    echo ""
    echo "=== Tornado Cash (--tornado) ==="
    for pin in "${TORNADO_PINS[@]}"; do
        echo "  $pin"
    done
}

# Parse arguments
PIN_ALL=false
PIN_NFTS=false
PIN_TORNADO=false
CUSTOM_HASHES=()

if [[ $# -eq 0 ]]; then
    show_usage
    exit 0
fi

while [[ $# -gt 0 ]]; do
    case $1 in
        --all)
            PIN_ALL=true
            shift
            ;;
        --nfts)
            PIN_NFTS=true
            shift
            ;;
        --tornado)
            PIN_TORNADO=true
            shift
            ;;
        --list)
            list_pins
            exit 0
            ;;
        --help|-h)
            show_usage
            exit 0
            ;;
        *)
            CUSTOM_HASHES+=("$1")
            shift
            ;;
    esac
done

# Execute pinning
echo ""
echo "🔗 IPFS Pinner"
echo "=============="

if [[ "$PIN_ALL" == true ]]; then
    print_info "Pinning ${#DEFAULT_PINS[@]} default dApps..."
    for hash in "${DEFAULT_PINS[@]}"; do
        pin_hash "$hash"
    done
fi

if [[ "$PIN_NFTS" == true ]]; then
    print_warning "Pinning ${#NFT_PINS[@]} NFT collections (this may take a while)..."
    for hash in "${NFT_PINS[@]}"; do
        pin_hash "$hash"
    done
fi

if [[ "$PIN_TORNADO" == true ]]; then
    print_info "Pinning ${#TORNADO_PINS[@]} Tornado Cash interfaces..."
    for hash in "${TORNADO_PINS[@]}"; do
        pin_hash "$hash"
    done
fi

if [[ ${#CUSTOM_HASHES[@]} -gt 0 ]]; then
    print_info "Pinning ${#CUSTOM_HASHES[@]} custom hash(es)..."
    for hash in "${CUSTOM_HASHES[@]}"; do
        pin_hash "$hash"
    done
fi

echo ""
print_success "Done!"