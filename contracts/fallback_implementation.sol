// SPDX-License-Identifier: MIT
pragma solidity ^0.8.2;

contract Storage{
    uint public num;
    address public implementation;

    constructor(address _implementation){
        implementation = _implementation;
    }

    fallback() external {
        (bool success, ) = implementation.delegatecall(msg.data);
        require(success, "delegatecall failed");
    }
}

contract V1{
    uint public num;

    function setNum(uint _num) public {
        num = _num;
    }
}
