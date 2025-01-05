// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title GasOptLedger
 * @notice Minimal, real-state token with batched minting to reduce per-transfer calldata
 *         Includes deterministic nonce sequencing per minter to prevent replay and allow
 *         reordering of batched calls without ambiguity.
 */
contract GasOptLedger {
    string public constant name = "GasOptLedger Token";
    string public constant symbol = "GOT";
    uint8 public constant decimals = 18;

    // Simple balance mapping for an ERC-20-like token (no allowances for simplicity)
    mapping(address => uint256) private _balances;
    uint256 public totalSupply;

    // Deterministic nonce per minter to sequence batched calls
    mapping(address => uint256) public nonces;

    // Ownership control (simple, no external deps)
    address public owner;

    event Transfer(address indexed from, address indexed to, uint256 value);
    event BatchMint(address indexed operator, address[] recipients, uint256[] amounts, uint256 totalMinted, uint256 nonceUsed);
    event OwnerChanged(address indexed previousOwner, address indexed newOwner);

    modifier onlyOwner() {
        require(msg.sender == owner, "GasOptLedger: not owner");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    /**
     * @notice Check balance of an account
     */
    function balanceOf(address account) external view returns (uint256) {
        return _balances[account];
    }

    /**
     * @notice Simple transfer (non-batched). Kept for compatibility and tests.
     */
    function transfer(address to, uint256 amount) external returns (bool) {
        address from = msg.sender;
        require(_balances[from] >= amount, "GasOptLedger: balance too low");
        _balances[from] -= amount;
        _balances[to] += amount;
        emit Transfer(from, to, amount);
        return true;
    }

    /**
     * @notice Batched minting to multiple recipients in a single txn
     * @param recipients Array of recipient addresses
     * @param amounts Array of amounts to mint per recipient (must align with recipients)
     * @param nonce The expected nonce for the caller; must equal current nonce to enable deterministic ordering
     */
    function batchMint(address[] calldata recipients, uint256[] calldata amounts, uint256 nonce) external {
        require(recipients.length == amounts.length, "GasOptLedger: length mismatch");
        // deterministic nonce sequencing
        require(nonce == nonces[msg.sender], "GasOptLedger: invalid nonce");
        uint256 total = 0;
        for (uint256 i = 0; i < recipients.length; i++) {
            total += amounts[i];
        }
        // Mint and update balances
        for (uint256 i = 0; i < recipients.length; i++) {
            _balances[recipients[i]] += amounts[i];
            emit Transfer(address(0), recipients[i], amounts[i]);
        }
        totalSupply += total;
        // advance nonce deterministically
        nonces[msg.sender] += 1;
        emit BatchMint(msg.sender, recipients, amounts, total, nonce);
    }

    /**
     * @notice Owner can transfer out accidental ETH sent to contract (if any)
     */
    function rescueETH(address to, uint256 amount) external payable onlyOwner {
        require(address(this).balance >= amount, "GasOptLedger: insufficient balance");
        (bool ok, ) = to.call{value: amount}("");
        require(ok, "GasOptLedger: ETH transfer failed");
    }

    /**
     * @notice Change contract ownership
     */
    function setOwner(address newOwner) external onlyOwner {
        require(newOwner != address(0), "GasOptLedger: zero address");
        emit OwnerChanged(owner, newOwner);
        owner = newOwner;
    }
}
