// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// IStorage : interface storage
interface IStorage {
    function getNum() external  view returns (uint);
    function addNum() external ;
}

contract Contract2{
    constructor(){

    }

    function proxyAdd() public{
        IStorage(0x64eBc7D246699db943917e8be1eB12C28B2aE322).addNum();
    }

    function proxyGet() public view returns(uint){
        uint value = IStorage(0x64eBc7D246699db943917e8be1eB12C28B2aE322).getNum();
        return value;
    }
}