// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {WalletVault} from "../src/WalletVault.sol";
import {MockERC20} from "../src/mocks/MockERC20.sol";

/// @notice Dependency-free tests: extend this suite with two candidate tests.
contract WalletVaultTest {
    MockERC20 internal token;
    WalletVault internal vault;

    function setUp() public {
        token = new MockERC20();
        vault = new WalletVault(address(token));
        token.mint(address(this), 100 ether);
        token.approve(address(vault), type(uint256).max);
    }

    function testConstructor() public {
        require(address(vault.asset()) == address(token), "wrong token");
        require(vault.balances(address(this)) == 0, "wrong initial balance");
    }

    // TODO: test deposit(10 ether), withdraw(4 ether), and remaining balance.
    // TODO: test that withdraw(1 ether) without a deposit reverts.
    // Tip: try/catch can test reverts without installing forge-std.
}
