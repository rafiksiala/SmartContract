// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;

/// @title Simple storage contract
/// @notice Demonstrates basic state variable manipulation in Solidity
contract SimpleStorage {

    /// @notice Integer stored in the contract's state
    uint private storedData;

    /// @notice Stores a new integer value
    /// @param x The value to store
    function set(uint x) public {
        storedData = x;
    }

    /// @notice Returns the currently stored value
    /// @return The stored integer
    function get() public view returns (uint) {
        return storedData;
    }

    /// @notice Increases the stored value by a given amount
    /// @param n The amount to add
    function increment(uint n) public {
        storedData += n;
    }

    /// @notice Decreases the stored value by a given amount
    /// @param n The amount to subtract
    function decrement(uint n) public {
        storedData -= n;
    }
}
