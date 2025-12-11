// SPDX-License-Identifier: MIT
pragma solidity >=0.8.2 < 0.9.0;

contract NameRegistry{
    mapping(address => string) names;

    function setName(string memory _name) public {
        names[msg.sender] = _name;
    }

    function getName(address _address) public view returns (string memory){
        return names[_address];
    }
}