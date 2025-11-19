#!/bin/bash

# Deploy CeloQuiz to Monad Testnet

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# Load environment variables
if [ -f .env ]; then
    source .env
else
    echo -e "${RED}❌ .env file not found!${NC}"
    exit 1
fi

echo -e "${GREEN}🚀 Deploying CeloQuiz to Monad Testnet...${NC}"
echo -e "${YELLOW}📍 Chain ID: 41454${NC}"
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

# Check balance
echo -e "${YELLOW}Checking balance...${NC}"
balance=$(cast balance $ADDRESS --rpc-url $MONAD_TESTNET_RPC_URL 2>/dev/null)
if [ $? -eq 0 ]; then
    echo -e "${GREEN}Balance: $balance wei${NC}"
else
    echo -e "${YELLOW}⚠️  Could not fetch balance - RPC may be unavailable${NC}"
fi
echo ""

# Deploy the contract using encrypted keystore
forge script script/DeployCeloQuiz.s.sol:DeployCeloQuiz \
    --rpc-url $MONAD_TESTNET_RPC_URL \
    --account defaultKey \
    --sender $ADDRESS \
    --broadcast \
    --legacy \
    -vvvv

if [ $? -eq 0 ]; then
    echo ""
    echo -e "${GREEN}✅ Deployment complete!${NC}"
    echo ""
    echo -e "${YELLOW}📝 Contract address saved in: broadcast/DeployCeloQuiz.s.sol/41454/run-latest.json${NC}"
    echo -e "${YELLOW}🔍 View on Explorer: https://explorer.testnet.monad.xyz/${NC}"
else
    echo ""
    echo -e "${RED}❌ Deployment failed!${NC}"
    exit 1
fi
