# 🌐 Multi-Chain Deployment Guide

Deploy CeloQuiz contract to multiple networks.

## 📋 Supported Networks

| Network | Chain ID | Testnet RPC | Faucet | Explorer |
|---------|----------|-------------|--------|----------|
| **Celo Sepolia** | 11142220 | https://forno.celo-sepolia.celo-testnet.org | [Get CELO](https://faucet.celo.org) | [Blockscout](https://celo-sepolia.blockscout.com) |
| **Base Sepolia** | 84532 | https://sepolia.base.org | [Get ETH](https://www.alchemy.com/faucets/base-sepolia) | [Basescan](https://sepolia.basescan.org) |
| **Monad Testnet** | 41454 | https://testnet.monad.xyz | [Get MON](https://faucet.monad.xyz) | [Explorer](https://explorer.testnet.monad.xyz) |
| **MegaETH Testnet** | TBD | https://testnet.megaeth.io | Check docs | [Explorer](https://explorer.testnet.megaeth.io) |

---

## 🚀 Quick Deployment

### 1. Celo Sepolia (Already Deployed ✅)

```bash
./deploy.sh
```

**Deployed Contract:** `0xda020CCF37fA621d0d2EbA36B1c4bB7a45F5ebcE`

### 2. Base Sepolia

```bash
# Get testnet ETH from faucet first
# https://www.alchemy.com/faucets/base-sepolia

chmod +x deploy-base.sh
./deploy-base.sh
```

**Setup:**
1. Get Base Sepolia ETH from faucet
2. Get Basescan API key from https://basescan.org/myapikey
3. Update `.env` with `BASESCAN_API_KEY`

### 3. Monad Testnet

```bash
# Get testnet MON from faucet first
# https://faucet.monad.xyz

chmod +x deploy-monad.sh
./deploy-monad.sh
```

**Note:** Monad is a high-performance EVM chain. May require `--legacy` flag.

### 4. MegaETH Testnet

```bash
# Check MegaETH docs for latest testnet info
# Get testnet tokens from their faucet

chmod +x deploy-megaeth.sh
./deploy-megaeth.sh
```

**Note:** MegaETH is cutting-edge. Verify RPC URLs and chain IDs from official docs.

---

## 📝 Before Deploying

### Check Your Balance

```bash
# Celo Sepolia
cast balance $ADDRESS --rpc-url $CELO_SEPOLIA_RPC_URL

# Base Sepolia
cast balance $ADDRESS --rpc-url $BASE_SEPOLIA_RPC_URL

# Monad
cast balance $ADDRESS --rpc-url $MONAD_TESTNET_RPC_URL

# MegaETH
cast balance $ADDRESS --rpc-url $MEGAETH_TESTNET_RPC_URL
```

### Test RPC Connection

```bash
# Celo
cast client --rpc-url $CELO_SEPOLIA_RPC_URL

# Base
cast client --rpc-url $BASE_SEPOLIA_RPC_URL

# Monad
cast client --rpc-url $MONAD_TESTNET_RPC_URL

# MegaETH
cast client --rpc-url $MEGAETH_TESTNET_RPC_URL
```

---

## 🔑 Get Testnet Tokens

### Celo Sepolia
- Primary: https://faucet.celo.org
- Google: https://cloud.google.com/application/web3/faucet/celo/sepolia

### Base Sepolia
- Alchemy: https://www.alchemy.com/faucets/base-sepolia
- QuickNode: https://faucet.quicknode.com/base/sepolia
- Bridge from Sepolia: https://bridge.base.org

### Monad Testnet
- Official Faucet: https://faucet.monad.xyz
- Check Discord for additional options

### MegaETH Testnet
- Check official documentation
- Join Discord for faucet access

---

## 🎯 After Deployment

### Save Contract Addresses

Create a file to track deployments:

```bash
# contracts/deployments.json
{
  "CeloQuiz": {
    "celoSepolia": {
      "address": "0xda020CCF37fA621d0d2EbA36B1c4bB7a45F5ebcE",
      "chainId": 11142220,
      "explorer": "https://celo-sepolia.blockscout.com/address/0xda020CCF37fA621d0d2EbA36B1c4bB7a45F5ebcE",
      "verified": true
    },
    "baseSepolia": {
      "address": "TBD",
      "chainId": 84532,
      "explorer": "TBD",
      "verified": false
    },
    "monadTestnet": {
      "address": "TBD",
      "chainId": 41454,
      "explorer": "TBD",
      "verified": false
    },
    "megaethTestnet": {
      "address": "TBD",
      "chainId": "TBD",
      "explorer": "TBD",
      "verified": false
    }
  }
}
```

### Verify Contracts

```bash
# Base Sepolia (auto-verified during deployment if API key is set)
forge verify-contract \
    <CONTRACT_ADDRESS> \
    src/CeloQuiz.sol:CeloQuiz \
    --chain-id 84532 \
    --etherscan-api-key $BASESCAN_API_KEY

# Celo Sepolia (already verified ✅)
# Monad & MegaETH - use respective block explorers
```

### Export ABIs

```bash
# Export ABI for each deployment
forge inspect CeloQuiz abi > ../celo-quiz-app/src/contracts/CeloQuiz.abi.json
```

---

## 🔧 Troubleshooting

### "Insufficient funds"
- Visit the respective faucet and request tokens
- Wait a few minutes for tokens to arrive
- Some faucets have rate limits (daily/hourly)

### "RPC connection failed"
- Check if RPC URL is correct
- Network might be under maintenance
- Try alternative RPC endpoints
- Check network status pages

### "Nonce too high/low"
- Reset your transaction history
- Wait a few blocks and retry

### "Gas estimation failed"
- Check contract compiles: `forge build`
- Run tests: `forge test`
- Simulate deployment first (remove `--broadcast`)

---

## 📚 Network Resources

### Celo
- Docs: https://docs.celo.org
- Discord: https://discord.gg/celo
- Status: https://status.celo.org

### Base
- Docs: https://docs.base.org
- Discord: https://discord.gg/buildonbase
- Status: https://status.base.org

### Monad
- Docs: https://docs.monad.xyz
- Discord: https://discord.gg/monad
- Twitter: https://twitter.com/monad_xyz

### MegaETH
- Docs: Check official website
- Discord: Check official website
- Twitter: https://twitter.com/megaeth

---

## ⚠️ Important Notes

- **Always test on testnets first** before mainnet deployment
- **Keep your keystore password secure**
- **Never commit private keys** to version control
- **Verify contracts** after deployment for transparency
- **Save all contract addresses** and transaction hashes
- **Monitor gas prices** on each network
- **Check network status** before large deployments

---

## 🎓 Best Practices

1. **Test Locally First**: Run `forge test` before deploying
2. **Simulate Deployment**: Remove `--broadcast` flag to simulate
3. **Use Encrypted Keystore**: Never use raw private keys
4. **Document Everything**: Save addresses, tx hashes, and deployment times
5. **Verify Immediately**: Verify contracts right after deployment
6. **Monitor Transactions**: Watch block explorers for confirmations
7. **Backup Broadcast Logs**: The `broadcast/` folder contains deployment details

---

Made with ❤️ for multi-chain deployment
