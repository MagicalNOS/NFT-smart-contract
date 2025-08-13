// SPDX-License-IdentifierL MIT
pragma solidity ^0.8.18;

import {MintBasicNFT,MintMoodNFT, FlipMoodNFT} from "../../script/Interaction.s.sol";
import {BasicNFT} from "../../src/BasicNFT.sol";
import {DeployBasicNFT} from "../../script/DeployBasicNFT.s.sol";
import {MoodNFT} from "../../src/MoodNFT.sol";
import {DeployMoodNFT} from "../../script/DeployMoodNFT.s.sol";
import {Test} from "forge-std/Test.sol";

contract BasicNFTInteractionTest is Test {
    BasicNFT public basicNFT;
    address public USER = msg.sender;
    function setUp() external {
        DeployBasicNFT deployer = new DeployBasicNFT();
        basicNFT = deployer.run();
    }

    function testMintBasicNFT() external {
        vm.prank(USER);
        MintBasicNFT mintBasicNFT = new MintBasicNFT();
        mintBasicNFT.mintNFT(address(basicNFT));
        assert(basicNFT.balanceOf(USER) == 1);
        assert(basicNFT.ownerOf(0) == USER);
    }
}

contract MoodNFTInteractionTest is Test {
    MoodNFT public moodNFT;
    address public USER = msg.sender;

    function setUp() external {
        DeployMoodNFT deployer = new DeployMoodNFT();
        moodNFT = deployer.run();
    }

    function testMintMoodNFT() external {
        vm.prank(USER);
        MintMoodNFT mintMoodNFT = new MintMoodNFT();
        mintMoodNFT.mintMoodNFT(address(moodNFT));
        assert(moodNFT.balanceOf(USER) == 1);
        assert(moodNFT.ownerOf(0) == USER);
        assert(moodNFT.tokenIdToMood(0) == MoodNFT.Mood.HAPPY);
    }

    function testFlipMood() external {
        vm.prank(USER);
        MintMoodNFT mintMoodNFT = new MintMoodNFT();
        mintMoodNFT.mintMoodNFT(address(moodNFT));
        
        vm.prank(USER);
        FlipMoodNFT flipMoodNFT = new FlipMoodNFT();
        flipMoodNFT.flipMoodNFT(address(moodNFT), 0);
        
        assert(moodNFT.tokenIdToMood(0) == MoodNFT.Mood.SAD);
    }
}