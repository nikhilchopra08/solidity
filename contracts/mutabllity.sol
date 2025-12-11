// SPDX-License-Identifier: MIT
pragma solidity ^0.8.3;

contract Storage{
    uint public num = 0;
    address implementation;

    constructor(address _implementation){
        num = 0;
        implementation = _implementation;
    }

    function setNum(uint _num) public {
        (bool success, ) = implementation.delegatecall(
            abi.encodeWithSignature("setNum(uint256)" , _num)
        );

        require(success, "Error while delegating call");
    }
}

contract ImplementationV1{
    uint public x;
    uint public num;

    function setNum(uint _num) public{
        x = _num;
    }
}

contract ImplementationV2{
    uint public x;
    uint public num;

    function setNum(uint _num) public{
        x = _num * 500;
    }
}