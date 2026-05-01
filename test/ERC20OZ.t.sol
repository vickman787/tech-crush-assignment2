// SPDX-License-Identifier: MIT
pragma solidity 0.8.33;

import {Test} from "forge-std/Test.sol";
import {ERC20OZ} from "../src/ERC20OZ.sol";

contract ERC20OZTest is Test {
    ERC20OZ token;

    address user = address(1);

    function setUp() public {
        token = new ERC20OZ("Ethereum", "ETH");
    }

    // 1. Test name
    function testName() public view {
        assertEq(token.name(), "Ethereum");
    }

    // 2. Test symbol
    function testSymbol() public view {
        assertEq(token.symbol(), "ETH");
    }

    // 3. Test initial supply
    function testInitialSupply() public view {
        assertEq(token.balanceOf(address(token)), 10000000000);
    }

    // 4. Owner can mint
    function testOwnerCanMint() public {
        token.mint(1000, user);
        assertEq(token.balanceOf(user), 1000);
    }

    // 5. Non-owner cannot mint
    function testNonOwnerCannotMint() public {
        vm.prank(user);
        vm.expectRevert();
        token.mint(1000, user);
    }

    // 6. Owner can burn
    function testBurn() public {
        token.burn(1000);
        assertEq(token.balanceOf(address(token)), 10000000000 - 1000);
    }
}