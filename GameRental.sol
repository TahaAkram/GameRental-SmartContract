// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0; 

contract GameRental {
    // state variables 
    address payable public owner; 
    bool public available;
    uint public ratePerDay; 

    event Log(address indexed sender, string message); 


    constructor() { 
        owner = payable (msg.sender);
        available = true;
        ratePerDay = 2 ether;
    }

    modifier onlyOwner() {
         require(msg.sender == owner, "Go away");
         _;
    }

    modifier isAvailable() {
    require(available, "GameRental is not available");
    _;  
    }
  

    function bookGameRental(uint numDay) public payable isAvailable {
   
       

        // Check payment amount 
        uint minOffer= ratePerDay * numDay;
        require(msg.value >= minOffer, "Not enough" ); 
    
        // Recieve payment 
        // owner.transfer(msg.value);
        (bool sent, ) = owner.call{value: msg.value}("");
        require(sent, "Failed to send Payment");

        // Make GameRental unavailable 
        available = false; 
        emit Log(msg.sender, "I got the videogame, not you");
        emit Log(owner, "Game has been Rented");

    }

    function makeGameRentalAvailable() public onlyOwner {
        // require(msg.sender == owner, "No Access.");
        available = true; 
    }
    
    function TransferOwnership(address payable newOwner) public onlyOwner{
       // require(msg.sender == owner, "Go away");
        require(newOwner != address(0), "Invalid adress");
        owner = newOwner; 
    }

    function updateRate(uint newRate) public onlyOwner {
        ratePerDay = newRate; 
        emit Log(msg.sender, "I have updated the GameRental rate.");
    }


}