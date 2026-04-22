// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";


contract FeeOnTransferTest is Test {
    FeeOnTransferToken token;
    ERC4626FeeOnTransfer vault;

    address user = address(1);

    function setUp() public {
        token = new FeeOnTransferToken();
        vault = new ERC4626FeeOnTransfer(address(token));

        token.mint(user, 100 ether);
    }

    function test_fee_on_transfer_bug() public {
        vm.startPrank(user);

        vault.deposit(100 ether);

        vm.stopPrank();

        uint256 assets = vault.totalAssets();
        uint256 shares = vault.totalSupply();

        assertLt(assets, shares); // undercollateralized
    }
}