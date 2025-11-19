#!/bin/bash

# Interact with CeloQuiz contract

source .env

CONTRACT_ADDRESS="0xda020CCF37fA621d0d2EbA36B1c4bB7a45F5ebcE"

echo "🎮 CeloQuiz Contract Interaction"
echo "================================"
echo ""
echo "1. Submit quiz score"
echo "2. Get your best score"
echo "3. Get leaderboard (top 10)"
echo "4. Get your attempts"
echo "5. View contract on explorer"
echo "6. Exit"
echo ""
read -p "Choose an option (1-6): " choice

case $choice in
    1)
        read -p "Enter your score (0-10): " score
        echo "📝 Submitting score $score..."
        cast send $CONTRACT_ADDRESS \
            "submitQuiz(uint8)" $score \
            --rpc-url $CELO_SEPOLIA_RPC_URL \
            --account defaultKey
        echo "✅ Score submitted!"
        ;;
    2)
        echo "🏆 Getting your best score..."
        result=$(cast call $CONTRACT_ADDRESS \
            "getBestScore(address)(uint8)" $ADDRESS \
            --rpc-url $CELO_SEPOLIA_RPC_URL)
        echo "Your best score: $result out of 10"
        ;;
    3)
        echo "📊 Getting top 10 leaderboard..."
        cast call $CONTRACT_ADDRESS \
            "getLeaderboard(uint256)" 10 \
            --rpc-url $CELO_SEPOLIA_RPC_URL
        ;;
    4)
        echo "📜 Getting your attempts..."
        cast call $CONTRACT_ADDRESS \
            "getUserAttempts(address)" $ADDRESS \
            --rpc-url $CELO_SEPOLIA_RPC_URL
        ;;
    5)
        echo "🔍 Opening in browser..."
        echo "https://celo-sepolia.blockscout.com/address/$CONTRACT_ADDRESS"
        ;;
    6)
        echo "👋 Goodbye!"
        exit 0
        ;;
    *)
        echo "❌ Invalid choice!"
        ;;
esac
