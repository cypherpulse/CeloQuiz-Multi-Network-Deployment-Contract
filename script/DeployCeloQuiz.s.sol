// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {CeloQuiz} from "../src/CeloQuiz.sol";
import {console} from "forge-std/console.sol";

/**
 * @title DeployCeloQuiz
 * @dev Deployment script for CeloQuiz contract
 * @notice Deploy to Celo Sepolia Testnet (Chain ID: 11142220)
 * 
 * Usage with encrypted keystore (RECOMMENDED):
 *   forge script script/DeployCeloQuiz.s.sol:DeployCeloQuiz \
 *     --rpc-url $CELO_SEPOLIA_RPC_URL \
 *     --account defaultKey \
 *     --sender <YOUR_ADDRESS> \
 *     --broadcast \
 *     --verify \
 *     -vvvv
 */
contract DeployCeloQuiz is Script {
    function run() external returns (CeloQuiz) {
        // Get deployer from environment or use msg.sender
        vm.startBroadcast();
        
        console.log("===========================================");
        console.log("Deploying CeloQuiz to Celo Sepolia Testnet");
        console.log("Chain ID: 11142220");
        console.log("Deployer:", msg.sender);
        console.log("===========================================");
        
        CeloQuiz celoQuiz = new CeloQuiz();
        
        console.log("");
        console.log("Deployment successful!");
        console.log("CeloQuiz deployed to:", address(celoQuiz));
        console.log("Owner:", celoQuiz.owner());
        console.log("Total Questions:", celoQuiz.totalQuestions());
        console.log("");
        console.log("Block Explorer:");
        console.log("https://celo-sepolia.blockscout.com/address/%s", address(celoQuiz));
        console.log("===========================================");
        
        vm.stopBroadcast();
        
        return celoQuiz;
    }
}
