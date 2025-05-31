// Lightweight reentrancy guard to be used by future state-changing external calls.
// This is intentionally minimal to avoid extra dependencies.
pragma solidity ^0.8.0;

abstract contract ReentrancyGuardLite {
    uint256 private _status;
    uint256 private constant _NOT_ENTERED = 1;
    uint256 private constant _ENTERED = 2;

    constructor() {
        _status = _NOT_ENTERED;
    }

    modifier nonReentrant() {
        // On the first call to nonReentrant, _status will be _NOT_ENTERED
        require(_status != _ENTERED, "ReentrancyGuardLite: reentrant call");
        _status = _ENTERED;
        _;
        _status = _NOT_ENTERED;
    }
}
