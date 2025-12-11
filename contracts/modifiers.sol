// SPDX-License-Identifier: MIT
pragma solidity >=0.8.2 <0.9.0;

contract Modifier {
    uint256 number;

    address owner;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(owner == msg.sender, "You are not the owner");
        _;
    }

    function add(uint a) public onlyOwner{
        number = number + a;
    }

    function sub(uint b) public onlyOwner{
        number = number - b;
    }

    function getNumber() public view onlyOwner returns (uint, uint, bool, string memory) {
        return (number, number, true, "Hello Nik");
    }

    function pureFunction(uint a, uint b ) public pure returns(uint){
        return a + b;
    }
}
