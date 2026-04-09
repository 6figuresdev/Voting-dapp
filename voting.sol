// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract Voting {

    address public owner;

    struct Proposal {
        string name;
        uint voteCount;
    }

    Proposal[] public proposals;

    mapping(address => bool) public hasVoted;

    constructor(string[] memory proposalNames) {
        owner = msg.sender;

        for (uint i = 0; i < proposalNames.length; i++) {
            proposals.push(Proposal({
                name: proposalNames[i],
                voteCount: 0
            }));
        }
    }

    function vote(uint proposalIndex) public {
        require(!hasVoted[msg.sender], "You have already voted");
        require(proposalIndex < proposals.length, "Invalid proposal");

        hasVoted[msg.sender] = true;
        proposals[proposalIndex].voteCount++;
    }

    function getProposals() public view returns (Proposal[] memory) {
        return proposals;
    }
}