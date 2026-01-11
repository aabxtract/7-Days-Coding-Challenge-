// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract FundingCampaign{
    struct Campaign{
        string name;
        string goal; 
        uint deadline;
        uint balance;
        address walletAddress;
        }
 mapping(string=>Campaign) public campaign ;

 function addCampaign(string memory _name, string memory _goal, uint256 deadline ,address _walletAddress)external  {
    Campaign storage newcampaign= campaign[_name];
    newcampaign.name = _name;
    newcampaign.goal = _goal;
    newcampaign.deadline=block.timestamp+ deadline*1 days ;//if deadline in weeks then change *7 to *days 
    newcampaign.walletAddress = _walletAddress;

 }

 function addBalance(string memory _name, uint _balance) public payable virtual {
    Campaign storage newcampaign= campaign[_name];
    newcampaign.balance += msg.value -_balance;
   require(keccak256(bytes(_name)) == keccak256(bytes(newcampaign.name)), "you have to be registered to fund");
 }


}