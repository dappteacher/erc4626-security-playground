// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";

contract Deploy is Script {
    function run() external {
        uint256 deployerKey = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(deployerKey);

        // Deploy mocks
        MockERC20 mock = new MockERC20();
        FeeOnTransferToken fot = new FeeOnTransferToken();

        // Deploy vulnerable vaults
        ERC4626Inflation vInflation = new ERC4626Inflation(address(mock));
        ERC4626FeeBroken vFee = new ERC4626FeeBroken(address(mock));
        ERC4626FeeOnTransfer vFot = new ERC4626FeeOnTransfer(address(fot));

        // Deploy fixed vaults
        ERC4626InflationFixed fInflation = new ERC4626InflationFixed(address(mock));
        ERC4626FeeFixed fFee = new ERC4626FeeFixed(address(mock));
        ERC4626FeeOnTransferFixed fFot = new ERC4626FeeOnTransferFixed(address(fot));

        vm.stopBroadcast();

        // Optional: log addresses for convenience
        console2.log("MockERC20:", address(mock));
        console2.log("FeeOnTransferToken:", address(fot));

        console2.log("Vulnerable Inflation:", address(vInflation));
        console2.log("Vulnerable FeeBroken:", address(vFee));
        console2.log("Vulnerable FeeOnTransfer:", address(vFot));

        console2.log("Fixed Inflation:", address(fInflation));
        console2.log("Fixed Fee:", address(fFee));
        console2.log("Fixed FeeOnTransfer:", address(fFot));
    }
}