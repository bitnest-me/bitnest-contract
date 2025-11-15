# BitNest Smart Contracts

**The Next-Generation Cryptocurrency Ecosystem**
*"Crypto Bank Smart Contracts on the Blockchain"*

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Solidity](https://img.shields.io/badge/Solidity-0.8.20-blue.svg)](https://docs.soliditylang.org/)
[![Hardhat](https://img.shields.io/badge/Built%20with-Hardhat-orange.svg)](https://hardhat.org/)

## Table of Contents

- [Overview](#overview)
- [Technical Features](#technical-features)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Configuration](#configuration)
- [Usage](#usage)
- [Project Structure](#project-structure)
- [Contract Architecture](#contract-architecture)
- [Network Information](#network-information)
- [Development](#development)
- [Security](#security)
- [Contributing](#contributing)
- [License](#license)
- [Resources](#resources)

## Overview

BitNest is a decentralized finance (DeFi) platform built on blockchain technology, designed to establish a distributed digital ecosystem characterized by transparency, accessibility, and inclusivity. The platform facilitates peer-to-peer economic circulation in a decentralized manner, providing secure principal-protected solutions that meet the global demand for capital flow, leasing, and rotating yield savings for both individual users and institutional participants.

### Vision

Our mission is to create a trustless, permissionless financial infrastructure that democratizes access to financial services while maintaining the highest standards of security and transparency through smart contract automation.

### Core Principles

- **Transparency**: All transactions and operations are verifiable on-chain
- **Accessibility**: Open to users and institutions worldwide without intermediaries
- **Inclusivity**: Designed to serve a diverse range of financial needs
- **Security**: Principal-protected mechanisms ensure capital safety
- **Decentralization**: Peer-to-peer architecture eliminates central points of failure

## Technical Features

### Smart Contract Framework
- **Solidity 0.8.20**: Latest stable compiler with enhanced security features
- **Hardhat Development Environment**: Professional-grade development, testing, and deployment
- **OpenZeppelin Contracts**: Industry-standard secure contract implementations
- **Modular Architecture**: Separated concerns for maintainability and upgradeability

### DeFi Capabilities
- **Automated Liquidity Management**: Seamless integration with Uniswap V3 protocol
- **Token Swap Mechanisms**: Efficient token exchange through PancakeSwap Router
- **Yield Optimization**: Strategic liquidity positioning for optimal returns
- **Principal Protection**: Secure mechanisms to safeguard user capital

### Development Tools
- Comprehensive testing suite with Chai and Mocha
- Gas reporting and optimization analysis
- Contract verification support for BSCScan
- TypeScript type generation for enhanced development experience
- Code coverage reporting for quality assurance
- Automated deployment scripts with network detection

## Prerequisites

- Node.js >= 16.0.0
- npm or yarn

## Installation

```bash
npm install
```

## Configuration

Copy the example environment file and configure your settings:

```bash
cp .env.example .env
```

Edit `.env` with your configuration:
- RPC URLs for different networks
- Private key for deployment (NEVER commit your real private key!)
- Etherscan API key for contract verification

## Usage

### Compile Contracts

```bash
npm run compile
```

### Run Tests

```bash
npm test
```

### Deploy Contracts

Local network:
```bash
npm run deploy
```

Specific network:
```bash
npx hardhat run scripts/deploy.js --network sepolia
```

### Generate Coverage Report

```bash
npm run coverage
```

### Clean Build Artifacts

```bash
npm run clean
```

## Project Structure

```
.
├── contracts/          # Solidity smart contracts
│   ├── BitNest.sol            # Core liquidity management contract
│   ├── MellionCoin.sol        # MEC ERC20 token implementation
│   ├── MecTokenBuyer.sol      # Automated token purchase mechanism
│   ├── UniswapUtil.sol        # Uniswap V3 utility library
│   └── IPositionManager.sol   # Position manager interface
├── scripts/           # Deployment and utility scripts
├── test/              # Contract test files
├── hardhat.config.js  # Hardhat configuration
└── README.md          # Project documentation
```

## Contract Architecture

### Core Contracts

#### BitNest.sol
The primary liquidity management contract that interfaces with Uniswap V3 Position Manager. Implements role-based access control for secure operation management.

**Key Features:**
- Automated liquidity provisioning
- Integration with Uniswap V3 protocol
- Role-based access control (Admin and Operator roles)
- Optimized for USDT liquidity management

#### MellionCoin.sol (MEC Token)
Standard BEP20/ERC20 token contract deployed on Binance Smart Chain.

**Token Specifications:**
- Name: Mellion Coin
- Symbol: MEC
- Total Supply: 300,000,000 MEC
- Decimals: 18
- Standard: ERC20 (OpenZeppelin implementation)

#### MecTokenBuyer.sol
Automated token purchase contract utilizing PancakeSwap V2 Router for executing USDT to MEC swaps.

**Functionality:**
- Automated token swapping through PancakeSwap
- Slippage protection mechanisms
- Event logging for transaction tracking
- Operator-controlled execution

#### UniswapUtil.sol
Mathematical utility library for Uniswap V3 liquidity calculations.

**Capabilities:**
- Price ratio calculations
- Liquidity amount computations
- Tick-to-price conversions
- Safe mathematical operations using assembly optimization

### Technical Stack

- **Solidity**: 0.8.20
- **Framework**: Hardhat 2.27.0
- **Dependencies**: OpenZeppelin Contracts 5.4.0
- **Network**: Binance Smart Chain (BSC)
- **Testing**: Hardhat Network, Chai, Mocha

## Development

### Writing Contracts

Add your Solidity contracts in the `contracts/` directory.

### Writing Tests

Add test files in the `test/` directory. Tests are written using Chai assertions and Hardhat Network Helpers.

### Deployment Scripts

Add deployment scripts in the `scripts/` directory.

## Network Information

### Binance Smart Chain (BSC) Mainnet

**Contract Addresses:**
- USDT Token: `0x55d398326f99059fF775485246999027B3197955`
- MEC Token: `0x9a79D9C9e521cb900D2584c74bb41997EB7BF49f`
- PancakeSwap V2 Router: `0x10ED43C718714eb63d5aA57B78B54704E256024E`
- Position Manager: `0x46A15B0b27311cedF172AB29E4f4766fbE7F4364`

**Network Parameters:**
- Chain ID: 56
- RPC URL: https://bsc-dataseed.binance.org/
- Block Explorer: https://bscscan.com/

## Security

### Best Practices

**Development Security:**
- Never commit your `.env` file or private keys to version control
- Use hardware wallets for mainnet deployments
- Implement comprehensive unit and integration tests
- Follow the principle of least privilege for role assignments

**Smart Contract Security:**
- All contracts utilize OpenZeppelin's battle-tested implementations
- Role-based access control (RBAC) for privileged operations
- SafeERC20 library for secure token transfers
- Reentrancy protection through OpenZeppelin's security patterns

**Pre-Deployment Checklist:**
- [ ] Complete security audit by reputable third-party auditors
- [ ] Extensive testing on testnets (BSC Testnet)
- [ ] Gas optimization verification
- [ ] Emergency pause mechanism testing
- [ ] Multi-signature wallet setup for contract ownership

**Audit Recommendations:**
- Conduct professional smart contract audits before mainnet deployment
- Implement bug bounty programs for ongoing security
- Regular security reviews for contract upgrades
- Monitor on-chain activities for suspicious patterns

### Risk Disclosure

Users and integrators should be aware of the inherent risks associated with DeFi protocols, including but not limited to smart contract vulnerabilities, market volatility, and regulatory uncertainties. Always conduct your own research and risk assessment.

## Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Resources

### Documentation
- [Hardhat Documentation](https://hardhat.org/docs)
- [Solidity Documentation](https://docs.soliditylang.org/)
- [OpenZeppelin Contracts](https://docs.openzeppelin.com/contracts/)
- [Ethereum Development Documentation](https://ethereum.org/en/developers/docs/)

### DeFi Protocols
- [Uniswap V3 Documentation](https://docs.uniswap.org/protocol/introduction)
- [PancakeSwap Documentation](https://docs.pancakeswap.finance/)
- [Binance Smart Chain Documentation](https://docs.bnbchain.org/)

### Security Resources
- [Smart Contract Security Best Practices](https://consensys.github.io/smart-contract-best-practices/)
- [OpenZeppelin Security](https://docs.openzeppelin.com/contracts/4.x/security)
- [CertiK Security Leaderboard](https://www.certik.com/)

### Community & Support
- GitHub Issues: Report bugs and request features
- Documentation: Comprehensive guides and API references
- Code Examples: Sample implementations and integration guides

---

**Built with ❤️ by the BitNest Team**

*Empowering the future of decentralized finance through innovative blockchain technology*
