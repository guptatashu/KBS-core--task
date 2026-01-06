// SPDX-License-Identifier: MIT

pragma solidity >= 0.5.0 < 0.9.0;

contract SavingsBank{
    address payable public owner;
    address payable people;

    constructor()
    {
        owner= payable(msg.sender);
        
     }
         function deposit() public payable{
       

    }



    
    function getBalance() public view returns(uint)
    {  require(msg.sender== owner);
        return address(this).balance;
    }

    function withdraw(uint _amount) public {
    require(msg.sender == owner, "Not owner");
    require(_amount <= address(this).balance, "Insufficient balance");

    (bool success, ) = owner.call{value: _amount}("");
    require(success, "ETH transfer failed");
}


}