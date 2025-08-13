// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {BasicNFT} from "../src/BasicNFT.sol";
import {MoodNFT} from "../src/MoodNFT.sol";
import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";

contract MintBasicNFT is Script {
    function run() external {
        address recentDeployedBasicNFT = DevOpsTools.get_most_recent_deployment("BasicNFT", block.chainid);
        mintNFT(recentDeployedBasicNFT);
    }

    function mintNFT(address basicNFTAddress) public {
        vm.startBroadcast();
        BasicNFT(basicNFTAddress).mintNFT("ipfs://QmaN1jRPtmzeqhp6s3mR1SRK4q1xWPvFvwqW1jyN6trir9/0");
        vm.stopBroadcast();
    }
}

contract MintMoodNFT is Script {
    function run() external {
        address recentDeployedMoodNFT = DevOpsTools.get_most_recent_deployment("MoodNFT", block.chainid);
        mintMoodNFT(recentDeployedMoodNFT);
    }

    function mintMoodNFT(address moodNFTAddress) public {
        vm.startBroadcast();
        MoodNFT(moodNFTAddress).mintMoodNFT();
        vm.stopBroadcast();
    }
}

contract FlipMoodNFT is Script {

    function run() external {
        address recentDeployedMoodNFT = DevOpsTools.get_most_recent_deployment("MoodNFT", block.chainid);
        flipMoodNFT(recentDeployedMoodNFT, 0); // Assuming tokenId 0 for simplicity
    }

    function run(uint256 tokenId) external {
        address recentDeployedMoodNFT = DevOpsTools.get_most_recent_deployment("MoodNFT", block.chainid);
        flipMoodNFT(recentDeployedMoodNFT, tokenId);
    }

    function flipMoodNFT(address moodNFTAddress, uint256 tokenId) public {
        vm.startBroadcast();
        MoodNFT(moodNFTAddress).flipMood(tokenId);
        vm.stopBroadcast();
    }
}
