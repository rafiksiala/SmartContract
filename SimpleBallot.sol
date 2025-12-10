// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;

/// @title Simple ballot contract
/// @notice Allows a chairperson to register voters and run a weighted vote over multiple proposals
contract Ballot {

    /// @notice Information about a single voter
    struct Voter {
        uint weight;    // weight of the vote (2 for chairperson, 1 for others)
        bool voted;     // if true, that person already voted
        uint8 vote;     // index of the voted proposal
        // address delegate; // could be used to implement delegation
    }

    /// @notice Information about a single proposal
    struct Proposal {
        uint voteCount; // number of accumulated votes
    }

    /// @notice Address of the chairperson (admin of the ballot)
    address public chairperson;

    /// @notice Mapping from voter address to voter information
    mapping(address => Voter) public voters;

    /// @notice List of proposals
    Proposal[] public proposals;

    /// @notice Emitted when a voter is registered
    event VoterRegistered(address voter);

    /// @notice Emitted when a vote is cast
    event VoteCast(address voter, uint8 proposal);

    /// @notice Create a new ballot with `_numProposals` different proposals
    /// @param _numProposals Number of proposals in this ballot
    constructor(uint8 _numProposals) {
        chairperson = msg.sender;
        voters[chairperson].weight = 2;

        for (uint8 i = 0; i < _numProposals; i++) {
            proposals.push(Proposal({voteCount: 0}));
        }
    }

    /// @notice Give `toVoter` the right to vote on this ballot
    /// @dev Only the chairperson can call this function
    /// @param toVoter Address of the voter to register
    function register(address toVoter) external {
        require(msg.sender == chairperson, "Only chairperson can register voters");
        require(!voters[toVoter].voted, "Voter already voted");
        require(voters[toVoter].weight == 0, "Voter already registered");

        voters[toVoter].weight = 1;
        voters[toVoter].voted = false;

        emit VoterRegistered(toVoter);
    }

    /// @notice Cast a vote for proposal `toProposal`
    /// @param toProposal Index of the proposal to vote for
    function vote(uint8 toProposal) external {
        Voter storage sender = voters[msg.sender];

        require(sender.weight > 0, "Not registered to vote");
        require(!sender.voted, "Already voted");
        require(toProposal < proposals.length, "Invalid proposal");

        sender.voted = true;
        sender.vote = toProposal;
        proposals[toProposal].voteCount += sender.weight;

        emit VoteCast(msg.sender, toProposal);
    }

    /// @notice Returns the index of the winning proposal
    /// @dev Reverts if no votes have been cast
    /// @return _winningProposal Index of the proposal with the most votes
    function winningProposal() external view returns (uint8 _winningProposal) {
        uint256 winningVoteCount = 0;

        for (uint8 prop = 0; prop < proposals.length; prop++) {
            if (proposals[prop].voteCount > winningVoteCount) {
                winningVoteCount = proposals[prop].voteCount;
                _winningProposal = prop;
            }
        }

        require(winningVoteCount > 0, "No votes cast");
    }
}
