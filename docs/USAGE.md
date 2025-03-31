# Usage

This repository contains a simple Hardhat-based setup for testing a gas-optimized transaction ledger.

Current changes focus on ensuring the test suite remains reliable and easy to extend with additional checks in the future.

Notes:
- The primary contract logic resides in contracts/GasOptLedger.sol (not modified in this incremental change).
- This document documents how to run the existing tests and how to add small, focused tests to validate behavior.
- To extend tests, add new files under test/ with Mocha/Chai style tests.
