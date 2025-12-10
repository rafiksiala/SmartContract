# Solidity Smart Contracts

A collection of smart contracts written during my Solidity learning journey.
Each contract focuses on a specific concept of Ethereum development: state variables, mappings, structs, modifiers, events, time-based logic, and voting mechanisms.

This repo showcases my progression from simple state manipulation to more structured contract design with events, role-based logic, and state machines.

## **Contracts Overview**

### **1. Greeter.sol**

A minimal contract demonstrating how to store and retrieve a string on-chain.

**Concepts practiced:**

* State variables
* Constructor
* Getter / setter
* View functions
* Basic NatSpec

---

### **2. SimpleStorage.sol**

A basic storage contract implementing set, get, increment, and decrement logic.

**Concepts practiced:**

* Private state variable
* Updating state
* Arithmetic operations
* Visibility keywords
* Clean function design

---

### **3. Bidder.sol**

A simple bidding contract that evaluates eligibility based on a minimum required bid.

**Concepts practiced:**

* `constant` values
* Conditional logic
* Clean setters
* Boolean state handling
* Lightweight business rules inside a smart contract

---

### **4. Coin.sol**

A minimal token-like contract inspired by the Solidity documentation.
Implements minting (restricted to a minter) and transferring tokens with events.

**Concepts practiced:**

* `mapping` for balances
* Role-based access control (`minter`)
* Events (`Sent`)
* Custom minting + transfer logic
* Error handling with `require`
* Foundations of ERC-20 mechanics

---

### **5. StateTrans.sol**

A time-based state machine that transitions through several stages (`Init → Reg → Vote → Done`) based on block timestamps.

**Concepts practiced:**

* Enums
* State machine logic
* Time control using `block.timestamp`
* Demonstration of stage transitions
* Internal tracking of time progression

---

### **6. SimpleBallot.sol**

A simplified yet complete on-chain voting system based on the classic Solidity documentation example.

The **chairperson registers voters**, who cast **weighted votes** across proposals.
The contract then **computes the winning proposal** based on vote counts.

**Concepts practiced:**

* Structs (`Voter`, `Proposal`)
* Mappings + dynamic arrays
* Weighted voting (chairperson = 2, others = 1)
* Admin-only functions
* Events for registration and votes
* Looping and tallying results
* Protecting state changes with `require`
* Validating input (proposal indices, voter rights)

This contract represents a clean, minimal implementation of a voting mechanism.

---

### **7. AdvancedBallot.sol**

An advanced version of the ballot system implementing:

#### ✔ **A full lifecycle using an enum state machine**

`Init → Reg → Vote → Done`

#### ✔ **Stage transitions controlled by time**

* `Reg → Vote` after a fixed duration
* `Vote → Done` when:

  * the time window ends, **or**
  * **all registered voters have voted**

#### ✔ **Participation-based logic**

* Tracks `totalVoters`
* Tracks `totalVotes`
* Ends voting early if everyone has voted

#### ✔ **Weighted voting system**

Same as the simple ballot.

#### ✔ **Robust validation & access control**

Using:

* `onlyChair`
* `validStage(Stage.X)` modifiers

#### ✔ **Events**

* `VoterRegistered`
* `VoteCast`
* `StageChanged`

This contract demonstrates more advanced engineering:
state machines, time windows, deterministic stage progression, and a more realistic on-chain voting workflow.

---

## **How to Run the Contracts**

### **Using Remix IDE**

1. Open [https://remix.ethereum.org](https://remix.ethereum.org)
2. Upload the contracts or paste them in the File Explorer
3. Select Solidity compiler `0.8.x`
4. Compile
5. Deploy using:

   * **Remix VM** (recommended for quick tests)
   * Injected provider (MetaMask)
   * Hardhat / Ganache (local blockchain)

Each contract is self-contained and deployable independently.

---

## **Technologies & Tools Used**

* Solidity `^0.8.0`
* Remix IDE
* Hardhat (for local testing)
* MetaMask (when needed)
* Ethereum Virtual Machine fundamentals

---

## **What This Repository Demonstrates**

This repo shows practical understanding of:

* State management in Solidity
* Mappings, arrays, and structs
* Function visibility & memory types
* Role-based logic and access control
* Events and logging
* Time-based contract behavior
* Voting algorithms and tallying
* Input validation with `require`
* Clean code structure with NatSpec
* State machine design
* Realistic vote lifecycle modeling
