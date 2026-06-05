// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract voting {

    struct Candidate{
        string name;
        uint voteCount;
    }
    Candidate[] public candidates;

    mapping (address => bool) public hasVoted;

    address public admin;

    constructor(){
        admin = msg.sender;
    }

    function addCandidate(string memory _name) public{
        require(msg.sender == admin ,"Only admin can add candidates");
        candidates.push (Candidate(_name,0));

    }

    function vote(uint index) public{
        require(!hasVoted [msg.sender] , "You have already voted");
        require(index < candidates.length ,"invalid candidate");

        candidates[index].voteCount += 1;
        hasVoted[msg.sender] = true;

    }

    function getCandidate() public view returns (Candidate[] memory){
        return candidates;
     }
}