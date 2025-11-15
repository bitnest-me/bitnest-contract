// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

/**
 * @title IncreaseLiquidityParams
 * @notice Parameters for increasing liquidity in a position
 */
struct IncreaseLiquidityParams {
    uint256 tokenId;
    uint256 amount0Desired;
    uint256 amount1Desired;
    uint256 amount0Min;
    uint256 amount1Min;
    uint256 deadline;
}

/**
 * @title IPositionManager
 * @notice Interface for Uniswap V3 Position Manager
 * @dev This interface defines the methods for managing liquidity positions
 */
interface IPositionManager {
    /**
     * @notice Increases liquidity in the current range
     * @param params The parameters necessary for the increase liquidity, encoded as IncreaseLiquidityParams
     * @return liquidity The new liquidity amount as a result of the increase
     * @return amount0 The amount of token0 used
     * @return amount1 The amount of token1 used
     */
    function increaseLiquidity(IncreaseLiquidityParams calldata params)
        external
        payable
        returns (
            uint128 liquidity,
            uint256 amount0,
            uint256 amount1
        );
}
