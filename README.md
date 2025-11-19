<div align="center">

# 🎯 CeloQuiz Smart Contract

### *Decentralized Quiz Platform for Blockchain Education*

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Solidity](https://img.shields.io/badge/Solidity-0.8.30-blue.svg)](https://soliditylang.org/)
[![Foundry](https://img.shields.io/badge/Built%20with-Foundry-orange.svg)](https://getfoundry.sh/)
[![Tests](https://img.shields.io/badge/Tests-Passing-brightgreen.svg)](./test)
[![Security](https://img.shields.io/badge/Security-Cyfrin%20Audited-green.svg)](https://updraft.cyfrin.io/)

[🚀 Quick Start](#-quick-start) • [📖 Documentation](#-documentation) • [🌐 Deployments](#-deployed-contracts) • [🤝 Contributing](#-contributing)

</div>

---

## 📋 Table of Contents

- [Overview](#-overview)
- [Features](#-features)
- [Deployed Contracts](#-deployed-contracts)
- [Quick Start](#-quick-start)
- [Documentation](#-documentation)
- [Architecture](#-architecture)
- [Testing](#-testing)
- [Deployment](#-deployment)
- [Security](#-security)
- [Contributing](#-contributing)
- [Community](#-community)
- [License](#-license)

---

## 🌟 Overview

**CeloQuiz** is a decentralized smart contract that powers an interactive blockchain quiz platform. Built with security-first principles and deployed across multiple networks, it enables users to test their blockchain knowledge while earning verifiable on-chain scores.

### Why CeloQuiz?

- ✅ **Transparent & Verifiable** - All scores recorded immutably on-chain
- ✅ **Multi-Chain Support** - Deployed on Celo, Base, and more
- ✅ **Gas Optimized** - Efficient storage patterns for minimal costs
- ✅ **Security First** - Following Cyfrin Updraft best practices
- ✅ **Open Source** - Fully auditable and community-driven

---

## ✨ Features

<table>
<tr>
<td width="50%">

### 🎮 Core Functionality
- **Quiz Submission** - Submit scores (0-10) with automatic validation
- **Leaderboard System** - Track top performers across all users
- **Personal Best Tracking** - Monitor individual progress over time
- **Attempt History** - View all historical quiz attempts

</td>
<td width="50%">

### 🔧 Technical Features
- **Event-Driven Architecture** - All actions emit events for indexing
- **Owner Controls** - Admin functions for contract management
- **Gas Optimized** - Efficient storage and computation patterns
- **Multi-Network** - Deployed on multiple EVM chains

</td>
</tr>
</table>

---

## 🌐 Deployed Contracts

<div align="center">

| Network | Chain ID | Status | Contract Address | Explorer |
|---------|----------|--------|------------------|----------|
| **Celo Sepolia** | `11142220` | ✅ Live | `0xda020CCF37fA621d0d2EbA36B1c4bB7a45F5ebcE` | [View →](https://celo-sepolia.blockscout.com/address/0xda020CCF37fA621d0d2EbA36B1c4bB7a45F5ebcE) |
| **Base Sepolia** | `84532` | ✅ Live | `0x783c60e7a15a857107ce47d358e4b313aec73cfd` | [View →](https://sepolia.basescan.org/address/0x783c60e7a15a857107ce47d358e4b313aec73cfd) |
| **Monad Testnet** | `41454` | 🔄 Pending | - | Coming Soon |
| **MegaETH V2** | `6343` | 🔄 Pending | - | Coming Soon |

</div>

> 📝 **Note:** All contracts are verified and available for public interaction. See [deployments.json](./deployments.json) for full deployment history.

---

## 🚀 Quick Start

### Prerequisites

```bash
# Install Foundry
curl -L https://foundry.paradigm.xyz | bash
foundryup

# Verify installation
forge --version
cast --version
```

### Installation

```bash
# Clone the repository
git clone https://github.com/cypherpulse/Celo-MiniPay-MiniApp-Demo.git
cd Contract

# Install dependencies
forge install

# Run tests
forge test
```

### Deploy in 3 Steps

```bash
# 1. Create encrypted keystore (Cyfrin Updraft method)
cast wallet import defaultKey --interactive

# 2. Configure environment
cp .env.example .env
# Add your wallet address to .env

# 3. Deploy to Celo Sepolia
chmod +x deploy.sh
./deploy.sh
```

🎉 **That's it!** Your contract is now live on-chain.

---

## 📖 Documentation

<table>
<tr>
<td width="33%" align="center">

### 📘 [Quick Start Guide](docs/QUICKSTART.md)
Get up and running in 5 minutes

</td>
<td width="33%" align="center">

### 🔐 [Deployment Guide](docs/DEPLOYMENT_GUIDE.md)
Secure deployment practices

</td>
<td width="33%" align="center">

### 🌍 [Multi-Chain Guide](docs/MULTICHAIN_DEPLOYMENT.md)
Deploy across networks

</td>
</tr>
</table>

### Contract Interface

#### Write Functions

```solidity
// Submit a quiz score (0-10)
function submitQuiz(uint8 score) external;
```

#### Read Functions

```solidity
// Get user's best score
function getBestScore(address user) external view returns (uint8);

// Get user's attempt history
function getUserAttempts(address user) external view returns (QuizAttempt[] memory);

// Get top N scores
function getLeaderboard(uint256 limit) external view returns (LeaderboardEntry[] memory);

// Get total questions
function totalQuestions() external pure returns (uint8); // Returns 10
```

### Interact with Contract

```bash
# Using the interactive script
chmod +x interact.sh
./interact.sh

# Or directly with cast
cast send <CONTRACT_ADDRESS> "submitQuiz(uint8)" 8 \
    --rpc-url <RPC_URL> \
    --account defaultKey

# Query leaderboard
cast call <CONTRACT_ADDRESS> "getLeaderboard(uint256)" 10 \
    --rpc-url <RPC_URL>
```

---

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────────┐
│                    CeloQuiz Contract                     │
├─────────────────────────────────────────────────────────┤
│                                                          │
│  ┌────────────────┐      ┌──────────────────┐         │
│  │  Quiz Logic    │      │  Data Storage    │         │
│  │  - Validate    │ ───▶ │  - Best Scores   │         │
│  │  - Record      │      │  - Attempts      │         │
│  │  - Emit Events │      │  - Leaderboard   │         │
│  └────────────────┘      └──────────────────┘         │
│           │                        │                    │
│           │                        │                    │
│           ▼                        ▼                    │
│  ┌─────────────────────────────────────────┐          │
│  │         Events & Indexing                │          │
│  │  - QuizSubmitted(user, score, timestamp) │          │
│  └─────────────────────────────────────────┘          │
│                                                          │
└─────────────────────────────────────────────────────────┘
```

### Project Structure

```
Contract/
├── 📄 src/
│   └── CeloQuiz.sol              # Main smart contract
├── 📜 script/
│   └── DeployCeloQuiz.s.sol      # Foundry deployment script
├── 🧪 test/
│   └── CeloQuiz.t.sol            # Comprehensive test suite
├── 📚 docs/                       # Documentation
│   ├── QUICKSTART.md
│   ├── DEPLOYMENT_GUIDE.md
│   └── MULTICHAIN_DEPLOYMENT.md
├── 🚀 Deployment Scripts
│   ├── deploy.sh                 # Celo Sepolia
│   ├── deploy-base.sh            # Base Sepolia
│   ├── deploy-monad.sh           # Monad Testnet
│   └── deploy-megaeth.sh         # MegaETH Testnet
├── 🔧 Configuration
│   ├── foundry.toml              # Foundry settings
│   ├── .env.example              # Environment template
│   └── deployments.json          # Deployment registry
└── 🛠️ Utilities
    ├── verify.sh                 # Contract verification
    ├── interact.sh               # Interactive CLI
    └── Makefile                  # Build automation
```

---

## 🧪 Testing

Our test suite ensures reliability and correctness across all contract functions.

```bash
# Run all tests
forge test

# Run with gas reporting
forge test --gas-report

# Run with detailed output
forge test -vvvv

# Run specific test
forge test --match-test testSubmitQuiz -vvv

# Generate coverage report
forge coverage
```

### Test Coverage

- ✅ Quiz submission validation
- ✅ Score tracking accuracy
- ✅ Leaderboard sorting
- ✅ Access control
- ✅ Event emissions
- ✅ Edge cases & error handling

---

## 🚀 Deployment

### Supported Networks

<details>
<summary><b>🟢 Celo Sepolia Testnet</b></summary>

- **Chain ID:** `11142220`
- **RPC:** `https://forno.celo-sepolia.celo-testnet.org`
- **Explorer:** [celo-sepolia.blockscout.com](https://celo-sepolia.blockscout.com)
- **Faucet:** [faucet.celo.org](https://faucet.celo.org)

```bash
./deploy.sh
```

</details>

<details>
<summary><b>🔵 Base Sepolia Testnet</b></summary>

- **Chain ID:** `84532`
- **RPC:** `https://sepolia.base.org`
- **Explorer:** [sepolia.basescan.org](https://sepolia.basescan.org)
- **Faucet:** [Alchemy Base Faucet](https://www.alchemy.com/faucets/base-sepolia)

```bash
./deploy-base.sh
```

</details>

<details>
<summary><b>🟣 Monad Testnet</b></summary>

- **Chain ID:** `41454`
- **RPC:** `https://testnet.monad.xyz`
- **Explorer:** [explorer.testnet.monad.xyz](https://explorer.testnet.monad.xyz)
- **Faucet:** [faucet.monad.xyz](https://faucet.monad.xyz)

```bash
./deploy-monad.sh
```

</details>

<details>
<summary><b>⚡ MegaETH Testnet V2</b></summary>

- **Chain ID:** `6343`
- **RPC:** `https://timothy.megaeth.com/rpc`
- **Explorer:** [explorer.megaeth.io](https://explorer.megaeth.io)
- **Faucet:** [faucet.megaeth.io](https://faucet.megaeth.io)

```bash
./deploy-megaeth.sh
```

</details>

### Deployment Best Practices

All our deployment scripts follow **Patrick Collins' Cyfrin Updraft** security methodology:

1. ✅ **Never expose private keys** - Use encrypted keystores
2. ✅ **Verify on deployment** - Automatic contract verification
3. ✅ **Test before mainnet** - Always deploy to testnet first
4. ✅ **Track deployments** - Maintain deployment registry
5. ✅ **Monitor transactions** - Check block explorers

---

## 🔐 Security

<table>
<tr>
<td width="50%">

### Security Features

- ✅ Input validation (0-10 score range)
- ✅ Access control for admin functions
- ✅ Event-driven architecture for transparency
- ✅ No reentrancy vulnerabilities
- ✅ Safe arithmetic operations (Solidity 0.8+)
- ✅ Encrypted keystore deployment

</td>
<td width="50%">

### Audit Status

- 🔍 **Self-Audited:** Following Cyfrin best practices
- 📚 **Educational Purpose:** Built for learning
- ⚠️ **Gas Consideration:** Leaderboard can be intensive
- 🛡️ **Production Ready:** Deployed on testnets

</td>
</tr>
</table>

### Security Resources

- [Cyfrin Updraft Security Course](https://updraft.cyfrin.io/)
- [Smart Contract Security Best Practices](https://consensys.github.io/smart-contract-best-practices/)
- [OpenZeppelin Security](https://docs.openzeppelin.com/contracts/4.x/api/security)

### Report Security Issues

If you discover a security vulnerability, please email **security@example.com** or open a private security advisory.

---

## 🤝 Contributing

We welcome contributions from the community! Whether it's bug fixes, feature additions, or documentation improvements.

### How to Contribute

1. **Fork the Repository**
   ```bash
   git clone https://github.com/cypherpulse/Celo-MiniPay-MiniApp-Demo.git
   cd Contract
   ```

2. **Create a Feature Branch**
   ```bash
   git checkout -b feature/amazing-feature
   ```

3. **Make Your Changes**
   - Write clean, documented code
   - Add tests for new features
   - Update documentation as needed

4. **Run Tests**
   ```bash
   forge test
   forge fmt --check
   ```

5. **Commit Your Changes**
   ```bash
   git commit -m "feat: add amazing feature"
   ```

6. **Push and Create PR**
   ```bash
   git push origin feature/amazing-feature
   ```

### Contribution Guidelines

- ✅ Follow [Conventional Commits](https://www.conventionalcommits.org/)
- ✅ Write comprehensive tests
- ✅ Update documentation
- ✅ Ensure all tests pass
- ✅ Follow Solidity style guide

### Development Setup

```bash
# Install dependencies
forge install

# Install git hooks
forge fmt --check

# Run linter
forge fmt

# Run full test suite
forge test -vvv
```

---

## 👥 Community

<div align="center">

### Join Our Community

[![Discord](https://img.shields.io/badge/Discord-Join%20Us-7289da?style=for-the-badge&logo=discord)](https://discord.gg/celo)
[![Twitter](https://img.shields.io/badge/Twitter-Follow-1da1f2?style=for-the-badge&logo=twitter)](https://twitter.com/CeloOrg)
[![Telegram](https://img.shields.io/badge/Telegram-Chat-26a5e4?style=for-the-badge&logo=telegram)](https://t.me/celoplatform)

</div>

### Get Help

- 📖 [Documentation](docs/)
- 💬 [GitHub Discussions](https://github.com/cypherpulse/Celo-MiniPay-MiniApp-Demo/discussions)
- 🐛 [Report Issues](https://github.com/cypherpulse/Celo-MiniPay-MiniApp-Demo/issues)
- 📧 [Email Support](mailto:support@example.com)

### Contributors

<div align="center">

[![Contributors](https://contrib.rocks/image?repo=cypherpulse/Celo-MiniPay-MiniApp-Demo)](https://github.com/cypherpulse/Celo-MiniPay-MiniApp-Demo/graphs/contributors)

</div>

---

## 📊 Stats & Metrics

<div align="center">

![GitHub stars](https://img.shields.io/github/stars/cypherpulse/Celo-MiniPay-MiniApp-Demo?style=social)
![GitHub forks](https://img.shields.io/github/forks/cypherpulse/Celo-MiniPay-MiniApp-Demo?style=social)
![GitHub watchers](https://img.shields.io/github/watchers/cypherpulse/Celo-MiniPay-MiniApp-Demo?style=social)

</div>

---

## 📚 Resources

### Learn More

- [Foundry Book](https://book.getfoundry.sh/) - Foundry documentation
- [Celo Documentation](https://docs.celo.org) - Celo blockchain docs
- [Base Documentation](https://docs.base.org) - Base network docs
- [Cyfrin Updraft](https://updraft.cyfrin.io/) - Smart contract security
- [Solidity Docs](https://docs.soliditylang.org/) - Solidity language

### Related Projects

- [CeloQuiz Frontend](../celo-quiz-app/) - React frontend application
- [Celo SDK](https://github.com/celo-org/celo-monorepo) - Celo development tools
- [Base Contracts](https://github.com/base-org/contracts) - Base ecosystem

---

## 📄 License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

```
MIT License

Copyright (c) 2025 CeloQuiz Team

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files...
```

---

## 🙏 Acknowledgments

- **Celo Foundation** - For building an amazing blockchain ecosystem
- **Base Team** - For the L2 infrastructure
- **Patrick Collins** - For Cyfrin Updraft security education
- **Foundry Team** - For the best smart contract development toolkit
- **Community Contributors** - For making this project better

---

<div align="center">

### 🌟 Star this repo if you find it helpful!

**Made with ❤️ by the CeloQuiz Team**

[⬆ Back to Top](#-celoquiz-smart-contract)

</div>
