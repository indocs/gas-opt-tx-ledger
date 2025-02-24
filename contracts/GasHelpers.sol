// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Small helper contract to provide a gas-lightweight example utility.
// This intentionally uses a very simple, cheap computation to avoid any
// extra gas overhead during deployment or interaction.
contract GasHelpers {
    // Returns double the input. Pure function to minimize gas usage.
    function doubleValue(uint256 x) external pure returns (uint256) {
        return x * 2;
    }

    // A tiny helper to compute the sum of the first n natural numbers.
    // Used to demonstrate a small, deterministic, gas-light compute path.
    function sumFirstN(uint256 n) external pure returns (uint256) {
        // Using arithmetic series formula: n*(n+1)/2
        return (n * (n + 1)) / 2;
    }
}
