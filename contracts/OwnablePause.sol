// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// A lightweight Ownable and Pausable utility contract to tighten security in downstream contracts.
// This is intentionally minimal to avoid introducing heavy dependencies.

contract OwnablePause {
    address public owner;
    bool public paused;

    event Paused(address indexed account);
    event Unpaused(address indexed account);

    modifier onlyOwner() {
        require(msg.sender == owner, "OwnablePause: caller is not the owner");
        _;
    }

    modifier whenNotPaused() {
        require(!paused, "OwnablePause: paused");
        _;
    }

    constructor() {
        owner = msg.sender;
        paused = false;
    }

    // Allows the owner to pause contract functionality
    function pause() external onlyOwner {
        if (!paused) {
            paused = true;
            emit Paused(msg.sender);
        }
    }

    // Allows the owner to resume contract functionality
    function unpause() external onlyOwner {
        if (paused) {
            paused = false;
            emit Unpaused(msg.sender);
        }
    }
}
