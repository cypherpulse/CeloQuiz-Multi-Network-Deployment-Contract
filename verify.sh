#!/bin/bash

# Verify CeloQuiz contract on Celo Sepolia Blockscout

CONTRACT_ADDRESS="0xda020CCF37fA621d0d2EbA36B1c4bB7a45F5ebcE"

echo "🔍 Verifying contract on Blockscout..."
echo "Contract: $CONTRACT_ADDRESS"
echo ""

forge verify-contract \
    $CONTRACT_ADDRESS \
    src/CeloQuiz.sol:CeloQuiz \
    --chain-id 11142220 \
    --verifier blockscout \
    --verifier-url https://celo-sepolia.blockscout.com/api \
    -vvvv

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Verification successful!"
    echo "🔍 View at: https://celo-sepolia.blockscout.com/address/$CONTRACT_ADDRESS"
else
    echo ""
    echo "⚠️ Verification failed or contract already verified"
    echo "🔍 Check manually: https://celo-sepolia.blockscout.com/address/$CONTRACT_ADDRESS"
fi
