// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

/**
 * @title MellionCoin
 * @dev Implementation of the MellionCoin token.
 * This is a standard BEP20 token contract deployed on Binance Smart Chain (BSC).
 * It implements the IERC20 interface using OpenZeppelin's ERC20 implementation.
 */
contract MellionCoin is ERC20 {
    /**
     * @dev Constructor that gives msg.sender all of existing tokens.
     * Mints the total supply of 300,000,000 tokens to the contract deployer.
     */
    constructor() ERC20("Mellion Coin", "MEC") {
        _mint(msg.sender, 300_000_000 * 10 ** decimals());
    }
}
