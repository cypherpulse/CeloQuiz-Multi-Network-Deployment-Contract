// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {CeloQuiz} from "../src/CeloQuiz.sol";

contract CeloQuizTest is Test {
    CeloQuiz public celoQuiz;
    address public owner = address(1);
    address public user1 = address(2);
    address public user2 = address(3);

    function setUp() public {
        vm.prank(owner);
        celoQuiz = new CeloQuiz();
    }

    function test_InitialState() public {
        assertEq(celoQuiz.owner(), owner);
        assertEq(celoQuiz.totalQuestions(), 10);
    }

    function test_SubmitQuiz() public {
        vm.prank(user1);
        celoQuiz.submitQuiz(8);
        
        assertEq(celoQuiz.bestScores(user1), 8);
    }

    function test_SubmitQuizInvalidScore() public {
        vm.prank(user1);
        vm.expectRevert("Invalid score");
        celoQuiz.submitQuiz(11);
    }

    function test_MultipleAttempts() public {
        vm.startPrank(user1);
        celoQuiz.submitQuiz(6);
        celoQuiz.submitQuiz(8);
        celoQuiz.submitQuiz(7);
        vm.stopPrank();
        
        assertEq(celoQuiz.bestScores(user1), 8);
        
        CeloQuiz.QuizAttempt[] memory attempts = celoQuiz.getUserAttempts(user1);
        assertEq(attempts.length, 3);
        assertEq(attempts[0].score, 6);
        assertEq(attempts[1].score, 8);
        assertEq(attempts[2].score, 7);
    }

    function test_Leaderboard() public {
        vm.prank(user1);
        celoQuiz.submitQuiz(8);
        
        vm.prank(user2);
        celoQuiz.submitQuiz(9);
        
        CeloQuiz.QuizAttempt[] memory leaderboard = celoQuiz.getLeaderboard(10);
        assertEq(leaderboard.length, 2);
        assertEq(leaderboard[0].score, 9);
        assertEq(leaderboard[0].participant, user2);
        assertEq(leaderboard[1].score, 8);
        assertEq(leaderboard[1].participant, user1);
    }

    function test_UpdateBestScore() public {
        vm.startPrank(user1);
        celoQuiz.submitQuiz(6);
        assertEq(celoQuiz.bestScores(user1), 6);
        
        celoQuiz.submitQuiz(9);
        assertEq(celoQuiz.bestScores(user1), 9);
        
        celoQuiz.submitQuiz(7);
        assertEq(celoQuiz.bestScores(user1), 9);
        vm.stopPrank();
    }

    function test_GetBestScore() public {
        vm.prank(user1);
        celoQuiz.submitQuiz(7);
        
        uint8 bestScore = celoQuiz.getBestScore(user1);
        assertEq(bestScore, 7);
    }

    function test_QuizCompletedEvent() public {
        vm.expectEmit(true, false, false, true);
        emit CeloQuiz.QuizCompleted(user1, 8, block.timestamp);
        
        vm.prank(user1);
        celoQuiz.submitQuiz(8);
    }
}
