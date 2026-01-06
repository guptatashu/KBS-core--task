// SPDX-License-Identifier: MIT

pragma solidity >= 0.5.0 < 0.9.0;

contract VotingSystem{

    uint public votesCandidate1;
    uint public votesCandidate2;
    address admin ;
    bool public votingOpen;


    mapping(address => bool) public hasVoted;
    

    constructor()
    {
        admin = msg.sender;
    }

    function vote(uint _candidateId) public {

       require(votingOpen==true, "Voting is closed");
       require(!hasVoted[msg.sender], "Already Voted");
       require(_candidateId == 1 || _candidateId == 2, "Invalid candidate");


    if (_candidateId == 1) 
     {
         votesCandidate1++;
     } 
    else 
    {
         votesCandidate2++;
    }

    hasVoted[msg.sender] = true;


    }

    function setVotingStatus(bool _status) public {
    require(msg.sender == admin, "Not admin");
    votingOpen = _status;
    }


    function getVotes() public view returns (uint, uint) 
    {
    return (votesCandidate1, votesCandidate2);
    }

    

}