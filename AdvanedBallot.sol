// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;

/// @title Time-based ballot with stages and weighted voting
/// @notice Chairperson registers voters, then voters can vote within a limited time window.
/// @dev Demonstrates voting logic, time-driven state machine, and stage transitions based
///      both on time and on all voters having cast their vote.
contract Ballot {

    /// @notice Information about a single voter
    struct Voter {
        uint weight;    // voting weight (2 for chairperson, 1 for others)
        bool voted;     // true if the voter already voted
        uint8 vote;     // index of the chosen proposal
        // address delegate; // for potential delegation features
    }

    /// @notice Information about a single proposal
    struct Proposal {
        uint voteCount; // accumulated votes
    }

    /// @notice Lifecycle stages of the ballot
    enum Stage { Init, Reg, Vote, Done }

    /// @notice Current stage
    Stage public stage;

    /// @notice Chairperson (admin of the ballot)
    address public chairperson;

    /// @notice Mapping of voters
    mapping(address => Voter) public voters;

    /// @notice List of proposals
    Proposal[] public proposals;

    /// @notice Timestamp when the current stage started
    uint public startTime;

    /// @notice Duration of each stage (for demonstration purposes)
    uint public constant STAGE_DURATION = 30 seconds;

    /// @notice Total number of eligible voters (with non-zero weight)
    uint public totalVoters;

    /// @notice Total number of votes cast
    uint public totalVotes;

    /// @notice Emitted when a voter is registered
    event VoterRegistered(address voter);

    /// @notice Emitted when a vote is cast
    event VoteCast(address voter, uint8 proposal);

    /// @notice Emitted when the stage changes
    event StageChanged(Stage newStage);

    // ----------------------------------------------------------
    //                      MODIFIERS
    // ----------------------------------------------------------

    /// @dev Restricts a function to the chairperson
    modifier onlyChair() {
        require(msg.sender == chairperson, "Only chairperson");
        _;
    }

    /// @dev Ensures the ballot is currently at the required stage
    modifier validStage(Stage reqStage) {
        require(stage == reqStage, "Wrong stage");
        _;
    }

    // ----------------------------------------------------------
    //                       CONSTRUCTOR
    // ----------------------------------------------------------

    /// @notice Creates a ballot with `_numProposals` proposals
    /// @param _numProposals Number of proposals in this ballot
    constructor(uint8 _numProposals) {
        chairperson = msg.sender;

        // Chairperson is a voter with weight 2 and not yet voted
        voters[chairperson].weight = 2;
        voters[chairperson].voted = false;
        totalVoters = 1; // chairperson counts as one eligible voter

        for (uint8 i = 0; i < _numProposals; i++) {
            proposals.push(Proposal({voteCount: 0}));
        }

        stage = Stage.Reg;
        startTime = block.timestamp;
        emit StageChanged(stage);
    }

    // ----------------------------------------------------------
    //                   INTERNAL STAGE UPDATER
    // ----------------------------------------------------------

    /// @dev Advances the stage if enough time has passed or if all voters have voted.
    ///
    /// Logic:
    ///   - Reg  -> Vote  : after STAGE_DURATION seconds (triggered by register() calls)
    ///   - Vote -> Done  : EITHER after STAGE_DURATION seconds OR when all voters have voted
    ///
    /// IMPORTANT:
    /// Stage transitions ONLY happen when this function is called by another function.
    /// The blockchain never runs this automatically.
    function _advanceStageIfNeeded() internal {
        if (stage == Stage.Reg) {
            // Time-based transition from Reg to Vote
            if (block.timestamp >= startTime + STAGE_DURATION) {
                stage = Stage.Vote;
                startTime = block.timestamp;
                emit StageChanged(stage);
            }
        } else if (stage == Stage.Vote) {
            bool timeOver = block.timestamp >= startTime + STAGE_DURATION;
            bool everyoneVoted = (totalVoters > 0 && totalVotes >= totalVoters);

            // Transition from Vote to Done either when time is over or all voters have voted
            if (timeOver || everyoneVoted) {
                stage = Stage.Done;
                emit StageChanged(stage);
            }
        }
    }

    // ----------------------------------------------------------
    //                     REGISTRATION LOGIC
    // ----------------------------------------------------------

    /// @notice Registers a voter during the registration phase
    /// @dev Only the chairperson can register voters
    /// @param toVoter Address of the voter to register
    function register(address toVoter)
        external
        onlyChair
        validStage(Stage.Reg)
    {
        require(!voters[toVoter].voted, "Already voted");
        require(voters[toVoter].weight == 0, "Already registered");

        voters[toVoter].weight = 1;
        voters[toVoter].voted = false;

        totalVoters += 1;

        emit VoterRegistered(toVoter);

        // May move from Reg -> Vote when enough time has passed
        _advanceStageIfNeeded();
    }

    // ----------------------------------------------------------
    //                       VOTING LOGIC
    // ----------------------------------------------------------

    /// @notice Casts a vote for a proposal during the voting stage
    /// @param toProposal Index of the proposal to vote for
    function vote(uint8 toProposal)
        external
        validStage(Stage.Vote)
    {
        Voter storage sender = voters[msg.sender];

        require(sender.weight > 0, "Not registered");
        require(!sender.voted, "Already voted");
        require(toProposal < proposals.length, "Invalid proposal");

        sender.voted = true;
        sender.vote = toProposal;
        proposals[toProposal].voteCount += sender.weight;

        totalVotes += 1;

        emit VoteCast(msg.sender, toProposal);

        // This may move from Vote -> Done when:
        //  - time is over, OR
        //  - all eligible voters have voted.
        _advanceStageIfNeeded();
    }

    // ----------------------------------------------------------
    //                       WINNER LOGIC
    // ----------------------------------------------------------

    /// @notice Returns the index of the winning proposal
    /// @dev Only callable once the stage is Done
    /// @return _winningProposal Index of the proposal with the most votes
    function winningProposal()
        external
        view
        validStage(Stage.Done)
        returns (uint8 _winningProposal)
    {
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
