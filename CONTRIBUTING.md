# Contributing to BitNest

Thank you for your interest in contributing to BitNest! We welcome contributions from the community and are grateful for any help you can provide.

## Table of Contents

- [Code of Conduct](#code-of-conduct)
- [How Can I Contribute?](#how-can-i-contribute)
- [Development Setup](#development-setup)
- [Pull Request Process](#pull-request-process)
- [Coding Standards](#coding-standards)
- [Commit Message Guidelines](#commit-message-guidelines)
- [Testing Guidelines](#testing-guidelines)

## Code of Conduct

This project and everyone participating in it is governed by our [Code of Conduct](CODE_OF_CONDUCT.md). By participating, you are expected to uphold this code. Please report unacceptable behavior to the project maintainers.

## How Can I Contribute?

### Reporting Bugs

Before creating bug reports, please check existing issues to avoid duplicates. When creating a bug report, include as many details as possible:

- **Use a clear and descriptive title**
- **Describe the exact steps to reproduce the problem**
- **Provide specific examples to demonstrate the steps**
- **Describe the behavior you observed and what you expected**
- **Include screenshots if applicable**
- **Specify the version, OS, and environment details**

### Suggesting Enhancements

Enhancement suggestions are tracked as GitHub issues. When creating an enhancement suggestion:

- **Use a clear and descriptive title**
- **Provide a detailed description of the proposed functionality**
- **Explain why this enhancement would be useful**
- **List any potential drawbacks or considerations**

### Code Contributions

1. **Fork the repository** and create your branch from `main`
2. **Make your changes** following our coding standards
3. **Add or update tests** as needed
4. **Ensure all tests pass** before submitting
5. **Update documentation** to reflect your changes
6. **Submit a pull request**

## Development Setup

### Prerequisites

- Node.js >= 16.0.0
- npm or yarn
- Git

### Setup Steps

```bash
# Clone your fork
git clone https://github.com/YOUR_USERNAME/bitnest-contract.git
cd bitnest-contract

# Install dependencies
npm install

# Copy environment variables
cp .env.example .env

# Compile contracts
npm run compile

# Run tests
npm test
```

## Pull Request Process

1. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make your changes and commit**
   - Follow our commit message guidelines
   - Keep commits atomic and focused
   - Write meaningful commit messages

3. **Update documentation**
   - Update README.md if needed
   - Add inline code comments
   - Update technical documentation

4. **Test your changes**
   ```bash
   npm test
   npm run coverage
   ```

5. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

6. **Create a Pull Request**
   - Provide a clear title and description
   - Reference any related issues
   - Include test results and coverage reports
   - Wait for review and address feedback

### Pull Request Review Criteria

Your PR will be reviewed based on:

- ✅ Code quality and adherence to standards
- ✅ Test coverage and passing tests
- ✅ Documentation completeness
- ✅ Security considerations
- ✅ Gas optimization for smart contracts
- ✅ Backward compatibility

## Coding Standards

### Solidity Style Guide

Follow the [Solidity Style Guide](https://docs.soliditylang.org/en/latest/style-guide.html):

- **Indentation**: 4 spaces
- **Line Length**: Maximum 120 characters
- **Naming Conventions**:
  - Contracts: `PascalCase`
  - Functions: `camelCase`
  - Variables: `camelCase`
  - Constants: `UPPER_CASE_WITH_UNDERSCORES`
  - Events: `PascalCase`

### Smart Contract Best Practices

- Use OpenZeppelin contracts when possible
- Implement proper access control
- Add comprehensive NatSpec comments
- Follow checks-effects-interactions pattern
- Optimize for gas efficiency
- Implement proper error handling

### JavaScript/TypeScript

- Use ES6+ features
- Follow Airbnb style guide
- Use meaningful variable names
- Add JSDoc comments for functions

## Commit Message Guidelines

Follow the [Conventional Commits](https://www.conventionalcommits.org/) specification:

```
<type>(<scope>): <subject>

<body>

<footer>
```

### Types

- **feat**: A new feature
- **fix**: A bug fix
- **docs**: Documentation changes
- **style**: Code style changes (formatting, etc.)
- **refactor**: Code refactoring
- **test**: Adding or updating tests
- **chore**: Maintenance tasks

### Examples

```
feat(contracts): add liquidity pool management

Implement automated liquidity management for Uniswap V3
- Add position increase functionality
- Implement role-based access control
- Add comprehensive tests

Closes #123
```

```
fix(token): correct decimal calculation in MellionCoin

The decimal calculation was using incorrect precision
causing rounding errors in token transfers.

Fixes #456
```

## Testing Guidelines

### Writing Tests

- Write tests for all new functionality
- Maintain or improve code coverage
- Use descriptive test names
- Test both success and failure cases
- Include edge cases and boundary conditions

### Test Structure

```javascript
describe("Contract", function () {
  describe("Function", function () {
    it("should behave correctly under normal conditions", async function () {
      // Arrange
      // Act
      // Assert
    });

    it("should revert when invalid input provided", async function () {
      // Test failure cases
    });
  });
});
```

### Running Tests

```bash
# Run all tests
npm test

# Run specific test file
npx hardhat test test/BitNest.test.js

# Run with coverage
npm run coverage

# Run with gas reporting
REPORT_GAS=true npm test
```

## Security

### Reporting Security Vulnerabilities

**DO NOT** create public issues for security vulnerabilities. Instead:

1. Email security concerns to the maintainers
2. Provide detailed information about the vulnerability
3. Allow time for the issue to be addressed
4. Coordinate public disclosure timing

### Security Checklist

Before submitting smart contract changes:

- ✅ Check for reentrancy vulnerabilities
- ✅ Validate all inputs
- ✅ Use SafeMath or Solidity 0.8+ overflow protection
- ✅ Implement proper access controls
- ✅ Consider front-running attacks
- ✅ Review gas optimization without sacrificing security
- ✅ Run static analysis tools (Slither, Mythril)

## Documentation

### Code Documentation

- Add NatSpec comments to all public/external functions
- Document complex algorithms and business logic
- Include usage examples where helpful
- Keep README.md up to date

### Example NatSpec

```solidity
/**
 * @notice Increases liquidity in the current position
 * @dev Uses Uniswap V3 Position Manager
 * @param usdtAmount The amount of USDT to add
 * @return liquidity The amount of liquidity tokens minted
 */
function increaseLiquidity(uint256 usdtAmount)
    public
    returns (uint128 liquidity)
{
    // Implementation
}
```

## Questions?

Feel free to:

- Open a discussion on GitHub
- Join our community channels
- Contact the maintainers

## License

By contributing to BitNest, you agree that your contributions will be licensed under the MIT License.

---

Thank you for contributing to BitNest! 🚀
