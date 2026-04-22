// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";


contract FeeMismatchTest is Test {
    MockERC20 token;
    ERC4626FeeBroken vault;

    address user = address(1);

    function setUp() public {
        token = new MockERC20();
        vault = new ERC4626FeeBroken(address(token));

        token.mint(user, 100 ether);
    }

    function test_fee_mismatch() public {
        vm.startPrank(user);

        uint256 preview = vault.previewDeposit(100 ether);
        vault.deposit(100 ether);

        uint256 actual = vault.balanceOf(user);

        vm.stopPrank();

        assertTrue(preview != actual); // mismatch proves bug
    }
}