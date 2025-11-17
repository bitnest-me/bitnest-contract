// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.9;
import "@openzeppelin/contracts/access/AccessControl.sol";
import "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";

interface IV2SwapRouter {
    function swapExactTokensForTokens(
        uint amountIn,
        uint amountOutMin,
        address[] calldata path,
        address to,
        uint deadline
    ) external returns (uint[] memory amounts);
}

contract MecTokenBuyer is AccessControl {
    using SafeERC20 for IERC20;
    bytes32 public constant OPERATOR_ROLE = keccak256("OPERATOR_ROLE");
    address public constant USDT = 0x55d398326f99059fF775485246999027B3197955;
    address public constant MEC = 0x9a79D9C9e521cb900D2584c74bb41997EB7BF49f;
    address public constant DEAD_ADDRESS = 0x000000000000000000000000000000000000dEaD;
    IV2SwapRouter public constant ROUTER = IV2SwapRouter(0x10ED43C718714eb63d5aA57B78B54704E256024E);
    uint256 public cumulativeUsdtSpent;
    uint256 public cumulativeMecBurned;

    event TokensPurchasedAndBurned(uint256 usdtAmount, uint256 mecAmount, uint256 timestamp);

    constructor() {
        _grantRole(DEFAULT_ADMIN_ROLE, msg.sender);
        _grantRole(OPERATOR_ROLE, msg.sender);
    }

    function approveRouter(uint256 amount) external onlyRole(DEFAULT_ADMIN_ROLE) {
        IERC20(USDT).approve(address(ROUTER), amount);
    }

    function swapUsdtForMec(uint256 amountIn, uint256 amountOutMin, uint256 deadline) external onlyRole(OPERATOR_ROLE) {
        require(deadline >= block.timestamp, "Transaction expired");
        require(deadline <= block.timestamp + 600, "Deadline limit exceeded");
        address[] memory path = new address[](2);
        path[0] = USDT;
        path[1] = MEC;

        // Swap USDT for MEC
        uint256[] memory amounts = ROUTER.swapExactTokensForTokens(amountIn, amountOutMin, path, address(this), deadline);

        uint256 mecReceived = amounts[1];

        // Burn all received MEC tokens by sending to dead address
        IERC20(MEC).safeTransfer(DEAD_ADDRESS, mecReceived);

        cumulativeUsdtSpent += amountIn;
        cumulativeMecBurned += mecReceived;

        emit TokensPurchasedAndBurned(amountIn, mecReceived, block.timestamp);
    }
}
