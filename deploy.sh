#!/bin/bash

# CeloQuiz Deployment Script (Cyfrin Updraft Method)
# Deploy to CELO Sepolia Testnet (Chain ID: 11142220)

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Load environment variables
if [ -f .env ]; then
    source .env
else
    echo -e "${RED}❌ .env file not found!${NC}"
    exit 1
fi

echo -e "${GREEN}🚀 Deploying CeloQuiz to CELO Sepolia Testnet...${NC}"
echo -e "${YELLOW}📍 Chain ID: 11142220${NC}"
echo ""

# Check if address is set
if [ -z "$ADDRESS" ]; then
    echo -e "${RED}❌ ADDRESS not set in .env file${NC}"
    echo -e "${YELLOW}Run: cast wallet address --account defaultKey${NC}"
    exit 1
fi

echo -e "${YELLOW}Deploying from: $ADDRESS${NC}"
echo -e "${YELLOW}⚠️  You will be prompted for your keystore password${NC}"
echo ""

# Deploy the contract using encrypted keystore
forge script script/DeployCeloQuiz.s.sol:DeployCeloQuiz \
    --rpc-url $CELO_SEPOLIA_RPC_URL \
    --account defaultKey \
    --sender $ADDRESS \
    --broadcast \
    --verify \
    --verifier blockscout \
    --verifier-url https://celo-sepolia.blockscout.com/api \
    -vvvv

if [ $? -eq 0 ]; then
    echo ""
    echo -e "${GREEN}✅ Deployment complete!${NC}"
    echo ""
    echo -e "${YELLOW}📝 Contract address saved in: broadcast/DeployCeloQuiz.s.sol/11142220/run-latest.json${NC}"
    echo -e "${YELLOW}🔍 View on Blockscout: https://celo-sepolia.blockscout.com/${NC}"
    echo -e "${YELLOW}🌉 Bridge: https://testnets.superbridge.app${NC}"
else
    echo ""
    echo -e "${RED}❌ Deployment failed!${NC}"
    exit 1
fi
