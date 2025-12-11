// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract Calculator{
    uint num = 0;
    constructor(uint _num){
        num = _num;
    }

    function add(uint _value) public  {
        num += _value;
    }

    function sub(uint _value) public  {
        num -= _value;
    }

    function multiple(uint _value) public  {
        num *= _value;
    }

    function divide(uint _value) public  {
        require(_value != 0, "Value cannot be zero");
        num /= _value;
    }

    function get() public view returns (uint) {
        return num;
    }
}
