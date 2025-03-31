# Testing Guide for Gas-Opt-Tx-Ledger

This document provides quick guidance to run and extend tests for the Gas-Opt-Tx-Ledger project.

Prerequisites
- Node.js (>=14) and npm/yarn
- Hardhat setup installed (npm install)
- TypeScript support enabled in hardhat with ts-node if you use TypeScript tests

Run tests
- Install dependencies: npm install
- Run tests: npm test

Test structure
- Tests are located in test/*.ts
- They leverage Hardhat's EVM environment and ethers.js for deployment and interaction
- Tests typically deploy contracts, simulate transactions, and assert expected outcomes

Writing a new test
1) Identify the contract you want to test (e.g., GasOptLedger).
2) Use existing setup utilities in test/setup.ts if available.
3) Write a new test file under test/ (e.g., test/OwnablePause.test.ts).
4) Use ethers.js to obtain signers and deploy the contract instance.
5) Interact with the contract and use expect from chai to assert outcomes.

Example scenario: Access control on pause (minimal, generic guidance)
- If the contract inherits OwnablePause and exposes pause/unpause, write a test to ensure only the owner can call pause/unpause.
- Steps (pseudo):
  - Deploy contract with owner as deployer
  - Get a non-owner signer
  - Expect non-owner calling pause() to revert with a message like "Ownable: caller is not the owner" or similar
  - Owner calls pause() and then verify paused state if a getter exists (e.g., paused() or isPaused())

Extending tests
- Add fixtures for common deployments to speed up test runs.
- Mock dependencies if the contract interacts with external systems.
- Ensure tests are deterministic by using hardhat network reset between test suites when needed.

Troubleshooting
- If tests fail due to gas price or nonce issues, consider using Hardhat's default fork or reset with Hardhat Network.
- For TypeScript tests, ensure tsconfig paths align with test imports.

Helpful tips
- Use console.log sparingly; prefer assertions for reliability.
- Validate both success paths and failure paths (reverts) to improve test coverage.

Happy testing!
