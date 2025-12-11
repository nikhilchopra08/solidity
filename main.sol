// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract NameStorage {
    string public userName;

    // Function to set the user's name
    function setName(string calldata _name) public {
        userName = _name;
    }

    // Function to get the user's name (optional, as public variable auto-generates a getter)
    function getName() public view returns (string memory) {
        return userName;
    }
}
