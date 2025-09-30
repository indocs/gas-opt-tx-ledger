// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// A tiny, gas-friendly utility library for common math helpers.
// Intentionally small and inline-friendly to avoid extra gas overhead
// when used by other contracts.
library MetaGas {
    // Returns the minimum of two unsigned integers
    function min(uint256 a, uint256 b) internal pure returns (uint256) {
        return a < b ? a : b;
    }

    // Returns the maximum of two unsigned integers
    function max(uint256 a, uint256 b) internal pure returns (uint256) {
        return a > b ? a : b;
    }

    // Adds two numbers without overflow checks to save gas when caller guarantees safety.
    // Note: Use with care. If overflow is possible, prefer safe arithmetic (default in 0.8+).
    function addUncheck(uint256 a, uint256 b) internal pure returns (uint256) {
        unchecked {
            return a + b;
        }
    }

    // Subtracts two numbers without underflow checks to save gas when caller guarantees safety.
    function subUncheck(uint256 a, uint256 b) internal pure returns (uint256) {
        unchecked {
            return a - b;
        }
    }
}
