// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {IERC20} from "./interfaces/IERC20.sol";

/// @notice 30-minute Solidity assessment starter. Not production-ready.
contract WalletVault {
    IERC20 public immutable asset;
    mapping(address => uint256) public balances;

    event Deposited(address indexed account, uint256 amount);
    event Withdrawn(address indexed account, uint256 amount);

    error ZeroAmount();
    error InsufficientBalance();
    error TransferFailed();

    constructor(address token) {
        require(token != address(0), "ZERO_TOKEN");
        asset = IERC20(token);
    }

    /// @notice Deposit tokens into your vault balance.
    function deposit(uint256 amount) external {
        // TODO: reject zero, transfer tokens from caller to vault,
        // update caller's balance, and emit Deposited.
        // Hint: asset.transferFrom(msg.sender, address(this), amount)
        revert("NOT_IMPLEMENTED");
    }

    /// @notice Withdraw tokens from your own vault balance.
    function withdraw(uint256 amount) external {
        // TODO: reject zero and insufficient balance,
        // decrease balance before transferring tokens, and emit Withdrawn.
        // Hint: asset.transfer(msg.sender, amount)
        revert("NOT_IMPLEMENTED");
    }
}
