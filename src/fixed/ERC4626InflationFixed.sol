// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "../mocks/MockERC20";

contract ERC4626InflationFixed {
    MockERC20 public asset;

    uint256 public totalSupply;
    mapping(address => uint256) public balanceOf;

    uint256 private constant VIRTUAL_SHARES = 1e6;
    uint256 private constant VIRTUAL_ASSETS = 1e6;

    constructor(address _asset) {
        asset = MockERC20(_asset);
    }

    function totalAssets() public view returns (uint256) {
        return asset.balanceOf(address(this));
    }

    function convertToShares(uint256 assets) public view returns (uint256) {
        return (assets * (totalSupply + VIRTUAL_SHARES)) /
            (totalAssets() + VIRTUAL_ASSETS);
    }

    function deposit(uint256 assets) external {
        uint256 shares = convertToShares(assets);

        asset.transferFrom(msg.sender, address(this), assets);

        balanceOf[msg.sender] += shares;
        totalSupply += shares;
    }
}
