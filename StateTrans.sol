// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;

/// @title State transition example based on time
/// @notice Demonstrates how to manage stage progression using timestamps
contract StateTrans {

    /// @notice Stages of the process
    enum Stage { Init, Reg, Vote, Done }

    /// @notice Current stage of the contract
    Stage public stage;

    /// @dev Stores the timestamp when the current stage started
    uint private startTime;

    /// @notice Tracks the last block timestamp observed during state changes
    uint public timeNow;

    /// @notice Initializes the contract in the Init stage and captures the starting timestamp
    constructor() {
        stage = Stage.Init;
        startTime = block.timestamp;
    }

    /// @notice Moves the contract to the next stage if at least 10 seconds have passed
    /// @dev This is for demonstration only — real workflows may use different timings
    function advanceState() public {
        timeNow = block.timestamp;

        if (timeNow <= startTime + 10 seconds) {
            return;
        }

        startTime = timeNow;

        if (stage == Stage.Init) {
            stage = Stage.Reg;
        } else if (stage == Stage.Reg) {
            stage = Stage.Vote;
        } else if (stage == Stage.Vote) {
            stage = Stage.Done;
        }
    }
}
