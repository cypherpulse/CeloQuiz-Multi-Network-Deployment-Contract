# Makefile for CeloQuiz Contract Deployment
# Following Patrick Collins' Cyfrin Updraft Best Practices
# Celo Sepolia Testnet (Chain ID: 11142220)

-include .env

.PHONY: all test clean deploy verify help install format anvil

# Contract Address (update after deployment)
CONTRACT_ADDRESS := 0xda020CCF37fA621d0d2EbA36B1c4bB7a45F5ebcE

# Colors for output
RED := \033[0;31m
GREEN := \033[0;32m
YELLOW := \033[1;33m
NC := \033[0m # No Color

help:
	@echo "$(GREEN)Available commands:$(NC)"
	@echo "  make install           - Install dependencies"
	@echo "  make build             - Build the contracts"
	@echo "  make test              - Run tests"
	@echo "  make test-verbose      - Run tests with verbose output"
	@echo "  make coverage          - Generate test coverage report"
	@echo "  make format            - Format code"
	@echo "  make lint              - Run linter"
	@echo "  make clean             - Clean build artifacts"
	@echo ""
	@echo "$(YELLOW)Setup commands:$(NC)"
	@echo "  make create-keystore   - Create encrypted keystore (ONE TIME)"
	@echo "  make get-address       - Get your wallet address"
	@echo "  make check-balance     - Check wallet balance"
	@echo ""
	@echo "$(YELLOW)Deployment commands:$(NC)"
	@echo "  make deploy            - Deploy to Celo Sepolia (SECURE)"
	@echo "  make verify            - Verify deployed contract"
	@echo "  make deploy-verify     - Deploy and verify in one command"
	@echo ""
	@echo "$(YELLOW)Interaction commands:$(NC)"
	@echo "  make submit-score      - Submit a quiz score (set SCORE=0-10)"
	@echo "  make get-best-score    - Get your best score"
	@echo "  make get-leaderboard   - Get top 10 leaderboard"
	@echo ""
	@echo "$(RED)⚠️  Celo Sepolia Testnet - Chain ID: 11142220$(NC)"

# Install dependencies
install:
	forge install foundry-rs/forge-std@v1.11.0 --no-commit

# Build contracts
build:
	forge build

# Run tests
test:
	forge test

# Run tests with verbose output
test-verbose:
	forge test -vvv

# Generate coverage
coverage:
	forge coverage

# Format code
format:
	forge fmt

# Lint code
lint:
	forge fmt --check

# Clean build artifacts
clean:
	forge clean

# ==================== SECURE DEPLOYMENT (CYFRIN METHOD) ====================

# Step 1: Create encrypted keystore (ONE TIME ONLY)
create-keystore:
	@echo "$(GREEN)Creating encrypted keystore...$(NC)"
	@echo "$(YELLOW)⚠️  You will be prompted to enter:$(NC)"
	@echo "  1. Your private key"
	@echo "  2. A strong password (save it in a password manager)"
	@cast wallet import defaultKey --interactive
	@echo "$(GREEN)✅ Keystore created successfully!$(NC)"
	@echo "$(YELLOW)📝 Note: Keystore saved in ~/.foundry/keystores/defaultKey$(NC)"

# Get your wallet address from keystore
get-address:
	@echo "$(GREEN)Your wallet address:$(NC)"
	@cast wallet address --account defaultKey

# Check CELO balance on Sepolia
check-balance:
	@echo "$(GREEN)Checking balance on Celo Sepolia testnet...$(NC)"
	@cast balance $(ADDRESS) --rpc-url $(CELO_SEPOLIA_RPC_URL)
	@echo ""
	@echo "$(YELLOW)💰 Need tokens? Visit: https://faucet.celo.org$(NC)"

# Test RPC connection
test-rpc:
	@echo "$(GREEN)Testing RPC connection...$(NC)"
	@cast client --rpc-url $(CELO_SEPOLIA_RPC_URL)

# Deploy to Celo Sepolia Testnet using encrypted keystore (RECOMMENDED)
deploy:
	@echo "$(GREEN)🚀 Deploying to CELO Sepolia Testnet...$(NC)"
	@echo "$(YELLOW)📍 Chain ID: 11142220$(NC)"
	@echo "$(YELLOW)⚠️  You will be prompted for your keystore password$(NC)"
	@forge script script/DeployCeloQuiz.s.sol:DeployCeloQuiz \
		--rpc-url $(CELO_SEPOLIA_RPC_URL) \
		--account defaultKey \
		--sender $(ADDRESS) \
		--broadcast \
		-vvvv
	@echo "$(GREEN)✅ Deployment complete!$(NC)"
	@echo "$(YELLOW)📝 Check broadcast/DeployCeloQuiz.s.sol/11142220/run-latest.json for details$(NC)"

# Verify contract on Blockscout (run after deployment)
verify:
	@echo "$(GREEN)Verifying contract on Blockscout...$(NC)"
	@echo "$(YELLOW)Contract: $(CONTRACT_ADDRESS)$(NC)"
	@forge verify-contract \
		$(CONTRACT_ADDRESS) \
		src/CeloQuiz.sol:CeloQuiz \
		--chain-id 11142220 \
		--verifier blockscout \
		--verifier-url https://celo-sepolia.blockscout.com/api \
		-vvvv
	@echo "$(GREEN)✅ Verification complete!$(NC)"

# Deploy and verify in one command
deploy-verify:
	@echo "$(GREEN)🚀 Deploying to CELO Sepolia Testnet...$(NC)"
	@echo "$(YELLOW)📍 Chain ID: 11142220$(NC)"
	@echo "$(YELLOW)⚠️  You will be prompted for your keystore password$(NC)"
	@forge script script/DeployCeloQuiz.s.sol:DeployCeloQuiz \
		--rpc-url $(CELO_SEPOLIA_RPC_URL) \
		--account defaultKey \
		--sender $(ADDRESS) \
		--broadcast \
		--verify \
		--verifier blockscout \
		--verifier-url https://celo-sepolia.blockscout.com/api \
		-vvvv
	@echo "$(GREEN)✅ Deployment and verification complete!$(NC)"

# Dry run (simulation) without broadcasting
simulate:
	@echo "$(GREEN)🔍 Simulating deployment...$(NC)"
	@forge script script/DeployCeloQuiz.s.sol:DeployCeloQuiz \
		--rpc-url $(CELO_SEPOLIA_RPC_URL) \
		--account defaultKey \
		--sender $(ADDRESS)

# ==================== CONTRACT INTERACTIONS ====================

# Submit quiz score (set SCORE=0-10)
submit-score:
	@echo "$(GREEN)Submitting quiz score $(SCORE)...$(NC)"
	@cast send $(CONTRACT_ADDRESS) \
		"submitQuiz(uint8)" $(SCORE) \
		--rpc-url $(CELO_SEPOLIA_RPC_URL) \
		--account defaultKey
	@echo "$(GREEN)✅ Score submitted!$(NC)"

# Get user's best score
get-best-score:
	@echo "$(GREEN)Getting best score for $(ADDRESS)...$(NC)"
	@cast call $(CONTRACT_ADDRESS) \
		"getBestScore(address)(uint8)" $(ADDRESS) \
		--rpc-url $(CELO_SEPOLIA_RPC_URL)

# Get leaderboard (top 10)
get-leaderboard:
	@echo "$(GREEN)Getting top 10 leaderboard...$(NC)"
	@cast call $(CONTRACT_ADDRESS) \
		"getLeaderboard(uint256)" 10 \
		--rpc-url $(CELO_SEPOLIA_RPC_URL)

# Get user attempts
get-attempts:
	@echo "$(GREEN)Getting user attempts for $(ADDRESS)...$(NC)"
	@cast call $(CONTRACT_ADDRESS) \
		"getUserAttempts(address)" $(ADDRESS) \
		--rpc-url $(CELO_SEPOLIA_RPC_URL)

# View contract on block explorer
view-contract:
	@echo "$(GREEN)Opening contract in browser...$(NC)"
	@echo "https://celo-sepolia.blockscout.com/address/$(CONTRACT_ADDRESS)"

# ==================== USEFUL COMMANDS ====================

# Install specific version of forge-std
update-deps:
	forge update

# Snapshot gas usage
snapshot:
	forge snapshot

# Open documentation
docs:
	forge doc --serve --port 3000

# Export ABI for frontend
export-abi:
	@echo "$(GREEN)Exporting ABI...$(NC)"
	@forge inspect CeloQuiz abi > ../celo-quiz-app/src/contracts/CeloQuiz.abi.json
	@echo "$(GREEN)✅ ABI exported to ../celo-quiz-app/src/contracts/CeloQuiz.abi.json$(NC)"
