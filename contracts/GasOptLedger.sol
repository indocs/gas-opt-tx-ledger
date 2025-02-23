// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./OwnablePause.sol";

// Gas-optimized ledger with controlled withdrawal for maintenance
contract GasOptLedger is OwnablePause {
    // Simple storage to demonstrate an additional privileged action without changing core flow

    // Fallback receive to accept ETH for testing withdrawal logic
    receive() external payable {}

    // Owner-only helper to withdraw funds from the contract
    // This is intentionally simple to avoid extra gas overhead in production flows
    function withdrawFunds(address payable to, uint256 amount) external onlyOwner returns (bool) {
        require(to != address(0), "Invalid recipient");
        require(address(this).balance >= amount, "Insufficient balance");
        to.transfer(amount);
        return true;
    }
}
