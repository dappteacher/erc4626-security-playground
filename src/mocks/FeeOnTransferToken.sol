// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "../mocks/MockERC20";

contract FeeOnTransferToken is MockERC20 {
    uint256 public feeBps = 200; // 2%

    function transfer(address to, uint256 amount) public override returns (bool) {
        uint256 fee = (amount * feeBps) / 10_000;
        uint256 received = amount - fee;

        balanceOf[msg.sender] -= amount;
        balanceOf[to] += received;
        return true;
    }

    function transferFrom(address from, address to, uint256 amount) public override returns (bool) {
        uint256 fee = (amount * feeBps) / 10_000;
        uint256 received = amount - fee;

        balanceOf[from] -= amount;
        balanceOf[to] += received;
        return true;
    }
}