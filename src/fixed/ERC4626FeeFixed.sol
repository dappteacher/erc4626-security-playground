// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "../mocks/MockERC20";

contract ERC4626FeeFixed {
    MockERC20 public asset;

    uint256 public totalSupply;
    mapping(address => uint256) public balanceOf;

    uint256 public feeBps = 100;

    constructor(address _asset) {
        asset = MockERC20(_asset);
    }

    function totalAssets() public view returns (uint256) {
        return asset.balanceOf(address(this));
    }

    function convertToShares(uint256 assets) public view returns (uint256) {
        uint256 supply = totalSupply;
        if (supply == 0) return assets;
        return (assets * supply) / totalAssets();
    }

    function _afterFee(uint256 assets) internal view returns (uint256) {
        uint256 fee = (assets * feeBps) / 10_000;
        return assets - fee;
    }

    function previewDeposit(uint256 assets) external view returns (uint256) {
        return convertToShares(_afterFee(assets));
    }

    function deposit(uint256 assets) external {
        uint256 net = _afterFee(assets);
        uint256 shares = convertToShares(net); // consistent

        asset.transferFrom(msg.sender, address(this), assets);

        balanceOf[msg.sender] += shares;
        totalSupply += shares;
    }
}