// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";
import {MoodNFT} from "../src/MoodNFT.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";

contract DeployMoodNFT is Script {
    function run() external  returns (MoodNFT) {
        string memory happySvg = vm.readFile("img/happy.svg");
        string memory sadSvg = vm.readFile("img/sad.svg");
        
        vm.startBroadcast();
        MoodNFT moodNFT = new MoodNFT(svgToURI(happySvg), svgToURI(sadSvg));
        vm.stopBroadcast();

        return moodNFT;
    }

    function svgToURI(string memory svg) public pure returns (string memory) {
        return string(abi.encodePacked("data:image/svg+xml;base64,", Base64.encode(bytes(svg))));
    }
}
