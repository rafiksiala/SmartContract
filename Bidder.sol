// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;

/// @title Simple bidding contract
/// @notice Allows a user to register a bid and determine eligibility based on a minimum bid value
contract Bidder {

    /// @notice Name of the bidder
    string public name = "Buffalo";

    /// @notice Bid amount submitted by the user
    uint public bidAmount;

    /// @notice Whether the bidder meets the minimum bid requirement
    bool public eligible;

    /// @notice Minimum required bid amount
    uint constant MIN_BID = 1000;

    /// @notice Updates the bidder's name
    /// @param newName The new name to register
    function setName(string memory newName) public {
        name = newName;
    }

    /// @notice Updates the bidder's bid amount
    /// @param amount Bid value to be stored
    function setBidAmount(uint amount) public {
        bidAmount = amount;
    }

    /// @notice Checks whether the user is eligible based on their bid amount
    function determineEligibility() public {
        eligible = (bidAmount >= MIN_BID);
    }
}
