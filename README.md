# Lean Gas-Optimized Ledger with Batching

This project implements a lean gas-optimized ledger with batching capabilities.

Key concepts:
- Batch minting to reduce per-transfer calldata
- Deterministic nonce sequencing per caller for replay resistance
- Simple access control (owner-only operations)

How to use:
- Deploy the contract
- Call batchMint with recipients and amounts, passing the current nonce for your address

Usage (Hardhat-focused)
- Prerequisites
  - Node.js and npm/yarn installed
  - A Hardhat project setup in this repository (hardhat.config.js, etc.)

- Install dependencies
  - npm install
  - or yarn install

- Compile
  - npx hardhat compile

- Test
  - npx hardhat test

- Deploy (local Hardhat node)
  - Start a local node: npx hardhat node
  - Deploy using a script (scripts/deploy.js)
  - Run deployment: npx hardhat run scripts/deploy.js --network localhost

- Interact (example)
  - Run a batch mint via a script (scripts/batchMint.js) or via a Hardhat console/script
  - Ensure you pass the current nonce for your address to enable replay resistance

- Notes
  - Replace network names and addresses as appropriate for your environment (localhost, testnet, mainnet)
  - Use deterministic nonces on the caller side to enable replay-resistant batch minting

Design Notes
- Gas considerations
  - Batch minting aggregates multiple mints into a single transaction, reducing per-transfer calldata and associated framing overhead.
  - Deterministic nonce sequencing per caller helps avoid gas-heavy replay vectors and reduces the need for excessive on-chain state changes to enforce replay protection.
  - Storage layout is kept simple to minimize SLOAD/SSTORE costs; consider packing related state and avoiding unnecessary storage writes.
  - Use of events for batch operations can provide cheaper off-chain tracking vs. on-chain reads, depending on the workflow.
  - calldata arrays for recipients and amounts minimize copy cost into memory during contract calls.
  - Where possible, avoid looping with unbounded iterations in state-changing paths; prefer bounded batch sizes or internal batching strategies.
  - Access control is kept minimal (owner-only) to reduce complexity and potential gas overhead from permission checks on frequent paths.
  - Nonce validation is designed to be a light pre-check before minting to reduce wasted gas on invalid attempts.
  - If extending with additional batch types, consider offering a capped batch size or a two-step nonce verification to balance UX and gas.

Example workflow (conceptual)
- Prepare two arrays: recipients[] and amounts[] for the batch.
- Retrieve current nonce for the caller (off-chain or via a view).
- Call batchMint(recipients, amounts, nonce) in a single transaction.
- Emit a BatchMint event with batch details for off-chain indexing.

If you’d like, I can tailor the