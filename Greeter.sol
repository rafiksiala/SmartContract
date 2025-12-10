// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;

/// @title Simple Greeter contract
/// @notice Stores a name and returns a greeting string
contract Greeter {
    /// @notice Name used in the greeting
    string public yourName;

    /// @notice Sets the initial name to "World"
    constructor() {
        yourName = "World";
    }

    /// @notice Updates the stored name
    /// @param name The new name to store
    function set(string memory name) public {
        yourName = name;
    }

    /// @notice Returns the current name
    /// @return The stored name
    function hello() public view returns (string memory) {
        return yourName;
    }
}
