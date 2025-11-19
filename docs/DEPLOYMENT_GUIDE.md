# 🔐 Secure Deployment Guide (Cyfrin Updraft Method)

This guide follows Patrick Collins' best practices for secure smart contract deployment.

## 🎯 Option 1: Encrypted Keystore (MOST SECURE - Recommended)

This is Patrick's recommended method from Cyfrin Updraft course.

### Step 1: Create Encrypted Keystore

```bash
# This will encrypt your private key with a password
cast wallet import defaultKey --interactive

# You'll be prompted:
# 1. Enter your private key
# 2. Enter a password to encrypt it
# 3. Confirm the password
```

**Important**: 
- Choose a strong password
- The keystore is saved in `~/.foundry/keystores/defaultKey`
- You only need to do this ONCE per machine
- Never commit this file to git

### Step 2: Deploy Using Keystore

```bash
# Deploy to CELO Alfajores Testnet
forge script script/DeployCeloQuiz.s.sol:DeployCeloQuiz \
    --rpc-url $CELO_ALFAJORES_RPC_URL \
    --account defaultKey \
    --sender <YOUR_WALLET_ADDRESS> \
    --broadcast \
    --verify \
    -vvvv

# You'll be prompted to enter your password
```

### Step 3: Verify Contract (if not auto-verified)

```bash
forge verify-contract \
    <DEPLOYED_CONTRACT_ADDRESS> \
    src/CeloQuiz.sol:CeloQuiz \
    --chain-id 44787 \
    --verifier blockscout \
    --verifier-url https://alfajores-blockscout.celo-testnet.org/api
```

---

## 🔑 Option 2: Environment Variable (Less Secure)

Only use this for testnets with minimal funds.

### Step 1: Update .env File

```bash
# Edit .env file
PRIVATE_KEY=0xYourPrivateKeyHere
CELO_ALFAJORES_RPC_URL=https://alfajores-forno.celo-testnet.org
```

### Step 2: Deploy Using .env

```bash
# Load environment variables
source .env

# Deploy
forge script script/DeployCeloQuiz.s.sol:DeployCeloQuiz \
    --rpc-url $CELO_ALFAJORES_RPC_URL \
    --private-key $PRIVATE_KEY \
    --broadcast \
    --verify \
    -vvvv
```

---

## 🎓 Option 3: Hardware Wallet (PRODUCTION - Most Secure)

For mainnet and production deployments.

### Using Ledger

```bash
forge script script/DeployCeloQuiz.s.sol:DeployCeloQuiz \
    --rpc-url $CELO_MAINNET_RPC_URL \
    --ledger \
    --sender <YOUR_LEDGER_ADDRESS> \
    --broadcast \
    --verify \
    -vvvv
```

### Using Trezor

```bash
forge script script/DeployCeloQuiz.s.sol:DeployCeloQuiz \
    --rpc-url $CELO_MAINNET_RPC_URL \
    --trezor \
    --sender <YOUR_TREZOR_ADDRESS> \
    --broadcast \
    --verify \
    -vvvv
```

---

## 📋 Pre-Deployment Checklist

### 1. Get CELO Testnet Tokens

Visit: https://faucet.celo.org
- Connect your wallet
- Request CELO tokens for Alfajores testnet

### 2. Verify Your Setup

```bash
# Check Foundry installation
forge --version

# Test RPC connection
cast client --rpc-url https://alfajores-forno.celo-testnet.org

# Check your wallet balance
cast balance <YOUR_ADDRESS> --rpc-url https://alfajores-forno.celo-testnet.org
```

### 3. Compile Contract

```bash
forge build
```

### 4. Run Tests

```bash
forge test -vvv
```

### 5. Estimate Gas

```bash
forge script script/DeployCeloQuiz.s.sol:DeployCeloQuiz \
    --rpc-url $CELO_ALFAJORES_RPC_URL
```

---

## 🚀 Quick Deployment Steps (Recommended Method)

### First Time Setup:

```bash
# 1. Create encrypted keystore (ONE TIME ONLY)
cast wallet import defaultKey --interactive

# 2. Get your wallet address
cast wallet address --account defaultKey

# 3. Fund your wallet from faucet
# Visit: https://faucet.celo.org

# 4. Verify balance
cast balance <YOUR_ADDRESS> --rpc-url https://alfajores-forno.celo-testnet.org
```

### Deploy:

```bash
# 5. Load environment (RPC URL only)
source .env

# 6. Deploy with encrypted key
forge script script/DeployCeloQuiz.s.sol:DeployCeloQuiz \
    --rpc-url $CELO_ALFAJORES_RPC_URL \
    --account defaultKey \
    --sender <YOUR_WALLET_ADDRESS> \
    --broadcast \
    --verify \
    -vvvv
```

---

## 📝 After Deployment

### 1. Save Contract Address

The deployed address will be in:
```
broadcast/DeployCeloQuiz.s.sol/44787/run-latest.json
```

### 2. Interact with Contract

```bash
# Submit a quiz score
cast send <CONTRACT_ADDRESS> \
    "submitQuiz(uint8)" 8 \
    --rpc-url $CELO_ALFAJORES_RPC_URL \
    --account defaultKey

# Get best score
cast call <CONTRACT_ADDRESS> \
    "getBestScore(address)" <YOUR_ADDRESS> \
    --rpc-url $CELO_ALFAJORES_RPC_URL

# Get leaderboard
cast call <CONTRACT_ADDRESS> \
    "getLeaderboard(uint256)" 10 \
    --rpc-url $CELO_ALFAJORES_RPC_URL
```

### 3. Update Frontend

Update your React app with the deployed contract address:
- Add contract address to a config file
- Import the ABI from `out/CeloQuiz.sol/CeloQuiz.json`

---

## 🔒 Security Best Practices (Patrick Collins Method)

### ✅ DO:
- Use encrypted keystores for all deployments
- Use hardware wallets for mainnet
- Keep your password secure (use password manager)
- Test on testnet first
- Verify contracts after deployment
- Use `.gitignore` for sensitive files

### ❌ DON'T:
- Never commit private keys to git
- Never share your private key or password
- Never use the same key for mainnet and testnet
- Don't deploy to mainnet without thorough testing
- Don't skip contract verification

---

## 🆘 Troubleshooting

### "Insufficient funds"
```bash
# Check balance
cast balance <YOUR_ADDRESS> --rpc-url $CELO_ALFAJORES_RPC_URL

# Get more from faucet
# https://faucet.celo.org
```

### "Invalid password"
```bash
# List your accounts
cast wallet list

# Re-import if needed
cast wallet import defaultKey --interactive
```

### "RPC connection failed"
```bash
# Test RPC
cast client --rpc-url https://alfajores-forno.celo-testnet.org

# Try alternative RPC
cast client --rpc-url https://celo-alfajores.infura.io/v3/<YOUR_INFURA_KEY>
```

---

## 📚 Additional Resources

- [Cyfrin Updraft Course](https://updraft.cyfrin.io/)
- [Foundry Book](https://book.getfoundry.sh/)
- [CELO Documentation](https://docs.celo.org)
- [Patrick Collins GitHub](https://github.com/PatrickAlphaC)
