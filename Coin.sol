// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;

/// @title Minimalistic coin example
/// @notice A simple token-like contract demonstrating minting and transfers
contract Coin {

    /// @notice Address allowed to mint new tokens
    address public minter;

    /// @notice Mapping of user balances
    mapping(address => uint) public balances;

    /// @notice Emitted when tokens are transferred
    /// @param from Source address
    /// @param to Destination address
    /// @param amount Amount transferred
    event Sent(address indexed from, address indexed to, uint amount);

    /// @notice Sets the deployer as the minter
    constructor() {
        minter = msg.sender;
    }

    /// @notice Creates new tokens and assigns them to a receiver
    /// @dev Only the minter can call this function
    /// @param receiver Address receiving the new tokens
    /// @param amount Number of tokens to mint
    function mint(address receiver, uint amount) public {
        require(msg.sender == minter, "Only minter can mint");
        balances[receiver] += amount;
    }

    /// @notice Sends tokens from the caller to a receiver
    /// @param receiver Recipient address
    /// @param amount Amount to send
    function send(address receiver, uint amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        balances[msg.sender] -= amount;
        balances[receiver] += amount;

        emit Sent(msg.sender, receiver, amount);
    }
}
