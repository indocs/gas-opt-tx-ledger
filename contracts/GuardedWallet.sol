// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import ./OwnablePause.sol;

// A minimal guarded wallet that can receive funds publicly, but only the owner
// can sweep funds out when the contract is not paused. This tightens security by
// combining a pause mechanism with an explicit privileged withdrawal path.
contract GuardedWallet is OwnablePause {
    event Received(address indexed from, uint256 amount);

    // Accept ether without data and log receipt
    receive() external payable {
        emit Received(msg.sender, msg.value);
    }

    // Privileged withdrawal: only the owner, and only when not paused
    function sweep(address to, uint256 amount) external onlyOwner whenNotPaused {
        require(to != address(0), "GuardedWallet: zero address");
        require(amount > 0, "GuardedWallet: amount must be > 0");
        require(address(this).balance >= amount, "GuardedWallet: insufficient balance");
        payable(to).transfer(amount);
    }
}
