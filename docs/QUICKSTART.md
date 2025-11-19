# 🚀 Quick Start: Deploy to Celo Sepolia Testnet

This is the **NEW** Celo developer testnet that replaces Alfajores.

## Network Information

| Property | Value |
|----------|-------|
| **Network Name** | Celo Sepolia |
| **Chain ID** | 11142220 |
| **Currency** | CELO |
| **RPC URL** | https://forno.celo-sepolia.celo-testnet.org |
| **OP-Node RPC** | https://op.celo-sepolia.celo-testnet.org |
| **Block Explorer** | https://celo-sepolia.blockscout.com |
| **Bridge** | https://testnets.superbridge.app |

## 📋 Prerequisites

1. **Install Foundry** (if not already installed)
   ```bash
   curl -L https://foundry.paradigm.xyz | bash
   foundryup
   ```

2. **Get Testnet Tokens**
   - **Option 1**: https://faucet.celo.org
   - **Option 2**: https://cloud.google.com/application/web3/faucet/celo/sepolia

## 🔐 Step 1: Create Encrypted Keystore (First Time Only)

This is the **SECURE** way recommended by Patrick Collins (Cyfrin Updraft):

```bash
cast wallet import defaultKey --interactive
```

You'll be prompted to:
1. Enter your private key
2. Create a strong password
3. Confirm the password

**Save your password securely!**

## 📝 Step 2: Get Your Wallet Address

```bash
cast wallet address --account defaultKey
```

Copy this address and update your `.env` file:

```bash
# Edit .env
ADDRESS=0xYourAddressHere
```

## 💰 Step 3: Fund Your Wallet

Visit one of the faucets and request testnet CELO:
- https://faucet.celo.org
- https://cloud.google.com/application/web3/faucet/celo/sepolia

## ✅ Step 4: Verify Setup

```bash
# Check your balance
cast balance $ADDRESS --rpc-url https://forno.celo-sepolia.celo-testnet.org

# Test RPC connection
cast client --rpc-url https://forno.celo-sepolia.celo-testnet.org
```

## 🚀 Step 5: Deploy Contract

### Option A: Using the deploy script

```bash
chmod +x deploy.sh
./deploy.sh
```

### Option B: Using forge directly

```bash
forge script script/DeployCeloQuiz.s.sol:DeployCeloQuiz \
    --rpc-url $CELO_SEPOLIA_RPC_URL \
    --account defaultKey \
    --sender $ADDRESS \
    --broadcast \
    --verify \
    -vvvv
```

You'll be prompted to enter your keystore password.

## 📍 Step 6: Find Your Contract Address

After deployment, find your contract address in:
```bash
broadcast/DeployCeloQuiz.s.sol/11142220/run-latest.json
```

Or check the terminal output!

## 🔍 Step 7: Verify on Block Explorer

Visit: https://celo-sepolia.blockscout.com/address/YOUR_CONTRACT_ADDRESS

## 🎯 Next Steps

### Interact with Your Contract

```bash
# Submit a quiz score
cast send <CONTRACT_ADDRESS> \
    "submitQuiz(uint8)" 8 \
    --rpc-url $CELO_SEPOLIA_RPC_URL \
    --account defaultKey

# Get best score
cast call <CONTRACT_ADDRESS> \
    "getBestScore(address)(uint8)" $ADDRESS \
    --rpc-url $CELO_SEPOLIA_RPC_URL

# Get leaderboard (top 10)
cast call <CONTRACT_ADDRESS> \
    "getLeaderboard(uint256)" 10 \
    --rpc-url $CELO_SEPOLIA_RPC_URL
```

### Export ABI for Frontend

```bash
forge inspect CeloQuiz abi > ../celo-quiz-app/src/contracts/CeloQuiz.abi.json
```

## 🆘 Troubleshooting

### "Insufficient funds"
- Visit faucet: https://faucet.celo.org
- Or: https://cloud.google.com/application/web3/faucet/celo/sepolia

### "Invalid password"
- Make sure you're entering the correct keystore password
- List accounts: `cast wallet list`

### "RPC connection failed"
- Check network: `cast client --rpc-url $CELO_SEPOLIA_RPC_URL`
- Verify your internet connection

## 📚 Resources

- [Celo Sepolia Docs](https://docs.celo.org)
- [Block Explorer](https://celo-sepolia.blockscout.com)
- [Cyfrin Updraft Course](https://updraft.cyfrin.io/)
- [Foundry Book](https://book.getfoundry.sh/)

---

## ⚠️ Important Notes

- **Celo Sepolia** is the NEW testnet (replaces Alfajores)
- **Chain ID**: 11142220 (different from Alfajores 44787)
- Always test on testnet before mainnet deployment
- Keep your keystore password secure
- Never commit private keys or passwords to git
