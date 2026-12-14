# Smart Contract Developer Assessment — Simple Token Vault

**Time limit:** Approximately 40 minutes  
**Stack:** Solidity 0.8.24 and Foundry

## Goal

Complete a small ERC-20 token vault. A user should be able to deposit tokens and later withdraw their own tokens. This exercise evaluates basic Solidity state management, token transfers, validation, and simple testing.

No Go service, frontend, deployment, or external dependencies are required.

## Getting started

Install [Foundry](https://book.getfoundry.sh/), then run:

```bash
forge build
forge test -vv
```

## Your tasks

Edit `src/WalletVault.sol` to implement the two TODO functions:

1. `deposit(uint256 amount)` — reject zero amounts; call the ERC-20 token's `transferFrom` to move tokens from the caller to the vault; increase `balances[msg.sender]` **only if the token transfer succeeds**; emit `Deposited`.
2. `withdraw(uint256 amount)` — reject zero amounts and withdrawals greater than the caller's balance; decrease `balances[msg.sender]` **before** calling the token's `transfer`; require the transfer to succeed; emit `Withdrawn`.

The contract already contains its constructor, token reference, balances mapping, events, and custom errors. Keep the existing function signatures.

For this short exercise, assume the provided standard mock ERC-20 token (no transfer fees, callbacks, or unusual return values). Advanced token compatibility, reentrancy guards, and internal transfers are **out of scope**.

## Testing

`test/WalletVault.t.sol` includes setup and a constructor test. Add at least **two tests**:

- A successful deposit followed by a withdrawal, checking the recorded balance.
- A withdrawal that exceeds the user's balance, checking that it reverts.

You may add more tests if time permits. The initial starter tests do not verify the TODO functions.

## Files

```text
src/WalletVault.sol           # Complete two TODO functions
src/interfaces/IERC20.sol     # Minimal ERC-20 interface
src/mocks/MockERC20.sol      # Provided test token
test/WalletVault.t.sol        # Extend with two tests
foundry.toml                 # Foundry configuration
```

## Evaluation

- **50%** Correct deposit and withdrawal behavior
- **25%** Validation and safe balance updates
- **25%** Meaningful tests and readable code

## Submission

Submit your completed project as a GitHub repository or ZIP archive, with a short note describing any unfinished work. Please spend no more than about 40 minutes.

**Note:** This is an intentionally incomplete assessment starter, not a production-ready vault. Do not deploy it with real assets.
