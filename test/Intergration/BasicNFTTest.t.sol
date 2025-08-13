// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {BasicNFT} from "../../src/BasicNFT.sol";
import {DeployBasicNFT} from "../../script/DeployBasicNFT.s.sol";

contract BasicNFTTest is Test {
    BasicNFT private basicNFT;

    address public USER = makeAddr("USER");

    modifier minted() {
        vm.startPrank(USER);
        basicNFT.mintNFT("ipfs://QmaN1jRPtmzeqhp6s3mR1SRK4q1xWPvFvwqW1jyN6trir9/0");
        vm.stopPrank();
        _;
    }

    function setUp() external {
        DeployBasicNFT deployer = new DeployBasicNFT();
        basicNFT = deployer.run();
    }

    function testNameIsCorrect() external view {
        string memory expectedName = "ChikawaNFT";
        string memory actualName = basicNFT.name();
        assert(keccak256(abi.encodePacked(expectedName)) == keccak256(abi.encodePacked(actualName)));
    }

    function testSymbolIsCorrect() external view {
        string memory expectedSymbol = "CHIKAWA";
        string memory actualSymbol = basicNFT.symbol();
        assert(keccak256(abi.encodePacked(expectedSymbol)) == keccak256(abi.encodePacked(actualSymbol)));
    }

    function testTokenURIIsCorrect() external minted {
        string memory expectedURI = "ipfs://QmaN1jRPtmzeqhp6s3mR1SRK4q1xWPvFvwqW1jyN6trir9/0";
        string memory actualURI = basicNFT.tokenURI(0);
        assert(keccak256(abi.encodePacked(expectedURI)) == keccak256(abi.encodePacked(actualURI)));
    }

    function testNFTCanMint() external minted {
        assert(basicNFT.ownerOf(0) == USER);
        assert(basicNFT.balanceOf(USER) == 1);
    }

    function testNFTCanApprove() external minted {
        vm.prank(USER);
        address approvedAddress = makeAddr("APPROVED");
        basicNFT.approve(approvedAddress, 0);
        assert(basicNFT.getApproved(0) == approvedAddress);
    }

    function testNFTCanTransfer() external minted {
        vm.startPrank(USER);
        address recipient = makeAddr("RECIPIENT");
        basicNFT.transferFrom(USER, recipient, 0);
        vm.stopPrank();
        assert(basicNFT.ownerOf(0) == recipient);
        assert(basicNFT.balanceOf(USER) == 0);
        assert(basicNFT.balanceOf(recipient) == 1);
    }

    function testNFTCanTransferWithApproval() external minted {
        vm.prank(USER);
        address approvaler = makeAddr("APPROVALER");
        basicNFT.approve(approvaler, 0);
        vm.startPrank(approvaler);
        basicNFT.safeTransferFrom(USER, approvaler, 0);
        vm.stopPrank();
        assert(basicNFT.ownerOf(0) == approvaler);
        assert(basicNFT.balanceOf(USER) == 0);
        assert(basicNFT.balanceOf(approvaler) == 1);
    }
}
