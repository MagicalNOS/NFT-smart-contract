# NFT Project with Foundry

A Foundry-based smart contract project for deploying and interacting with NFT contracts, including BasicNFT and MoodNFT implementations.

## Table of Contents

- [Overview](#overview)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Project Structure](#project-structure)
- [Usage](#usage)
- [Deployment](#deployment)
- [Interactions](#interactions)
- [Network Configuration](#network-configuration)
- [Testing](#testing)
- [Contributing](#contributing)

## Overview

This project contains smart contracts for NFT implementations built with Foundry. It includes:

- **BasicNFT**: A standard NFT contract implementation
- **MoodNFT**: An NFT contract with mood-changing functionality
- Deployment scripts for multiple networks
- Interaction scripts for minting and managing NFTs

## Example in Fuji Testnet

- [BasicNFT](https://testnet.snowtrace.io/address/0xc5edbf7d396c18f05fcdd643623fe3ef966bdb21)

- [MoodNFT](https://testnet.snowtrace.io/address/0xcb084df6e043721aaba75738ff246d1b9e3afaef)

## Prerequisites

- [Foundry](https://book.getfoundry.sh/getting-started/installation)
- [Git](https://git-scm.com/)

## Installation

1. Clone the repository:
```bash
git clone https://github.com/MagicalNOS/NFT-smart-contract.git
cd NFT-smart-contract
```

2. Install dependencies:
```bash
make install
```

This will install the following dependencies:
- `cyfrin/foundry-devops`
- `foundry-rs/forge-std`
- `OpenZeppelin/openzeppelin-contracts`

3. Create a `.env` file and configure your environment variables:
```bash
# Network Configuration
SEPOLIA_RPC_URL=your_sepolia_rpc_url
SEPOLIA_PRIVATE_KEY=your_private_key
FUJI_RPC_URL=your_fuji_rpc_url
FUJI_PRIVATE_KEY=your_private_key
ETHERSCAN_API_KEY=your_etherscan_api_key
```

## Project Structure

```
├── src/                    # Smart contract source files
├── script/                 # Deployment and interaction scripts
├── test/                   # Test files
├── lib/                    # Dependencies
├── out/                    # Compiled contracts
├── broadcast/              # Deployment artifacts
├── img/                    # Image assets
├── Makefile               # Build and deployment commands
├── foundry.toml           # Foundry configuration
└── .env                   # Environment variables
```

## Usage

### Available Commands

Get help with available commands:
```bash
make help
```

### Build and Test

Build the project:
```bash
make build
```

Run tests:
```bash
make test
```

Run tests with gas snapshots:
```bash
make snapshot
```

Format code:
```bash
make format
```

Clean build artifacts:
```bash
make clean
```

### Local Development

Start a local Anvil node:
```bash
make anvil
```

This starts an Anvil instance with:
- Mnemonic: `test test test test test test test test test test test junk`
- Step tracing enabled
- 1-second block time

## Deployment

### Deploy to Local Network (Anvil)

Deploy BasicNFT:
```bash
make deploybasicnft
```

Deploy MoodNFT:
```bash
make deploymoodnft
```

### Deploy to Testnet

Deploy to Sepolia:
```bash
make deploybasicnft ARGS="--network sepolia"
make deploymoodnft ARGS="--network sepolia"
```

Deploy to Fuji (Avalanche testnet):
```bash
make deploybasicnft ARGS="--network fuji"
make deploymoodnft ARGS="--network fuji"
```

## Interactions

### Minting NFTs

Mint BasicNFT (local):
```bash
make mintbasicnft
```

Mint BasicNFT (testnet):
```bash
make mintbasicnft ARGS="--network sepolia"
```

Mint MoodNFT:
```bash
make mintmoodnft
make mintmoodnft ARGS="--network sepolia"
```

### MoodNFT Operations

Flip the mood of a MoodNFT:
```bash
make flipmoodnft
make flipmoodnft ARGS="--network sepolia"
```

## Network Configuration

The project supports the following networks:

### Local Development
- **Anvil**: Uses default Anvil configuration with localhost RPC

### Testnets
- **Sepolia**: Ethereum testnet with Etherscan verification
- **Fuji**: Avalanche testnet with Routescan verification

Network-specific configurations are automatically applied based on the `--network` flag.

## Testing

Run the full test suite:
```bash
forge test
```

Run tests with verbosity:
```bash
forge test -vvv
```

Generate gas usage report:
```bash
forge test --gas-report
```

## File Permissions

The project is configured with the following file system permissions:
- Read access to `./broadcast` (deployment artifacts)
- Read access to `./reports` (test reports)  
- Read access to `./img/` (image assets)

## Dependencies and Remappings

The project uses OpenZeppelin contracts with the following remapping:
```
@openzeppelin/contracts/ → lib/openzeppelin-contracts/contracts/
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Run the test suite
6. Submit a pull request

## License

[MIT](./License)

## Additional Resources

- [Foundry Documentation](https://book.getfoundry.sh/)
- [OpenZeppelin Contracts](https://docs.openzeppelin.com/contracts/)

## Troubleshooting

### Common Issues

1. **Installation fails**: Ensure you have the latest version of Foundry installed
2. **Network connection issues**: Check your RPC URLs and network connectivity
3. **Private key issues**: Ensure your private keys are correctly set in `.env`
4. **Gas estimation failures**: Try increasing gas limits or checking network congestion

For more help, please open an issue in the repository.