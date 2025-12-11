// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Inhertiance{
    uint startTime;
    uint tenYears;
    uint public lastVisited;
    address owner;
    address payable  recipient;
    uint public balance;

    constructor(address payable _recipient){
        owner = msg.sender;
        tenYears = 10;
        startTime = block.timestamp;
        lastVisited = block.timestamp;
        recipient = _recipient;
    }

    modifier onlyOwner() {
        require(msg.sender == owner);
        _;
    }

    modifier onlyRecipient(){
        require(msg.sender == recipient);
        _;
    }

    function deposit() public onlyOwner payable {
        lastVisited = block.timestamp;
        balance += msg.value;
    }

    function ping() public onlyOwner {
        lastVisited = block.timestamp;
    }

    function claim() public onlyRecipient {
        require(lastVisited < block.timestamp - tenYears);
        payable(recipient).transfer(address(this).balance);
    }
}