// SPDX-License-Identifier: MIT
pragma solidity ^0.8.2;

contract token{
    address public owner;
    mapping(address => uint) balances;

    mapping(address => mapping(address => uint)) public allowances;

    uint public  nik;

    constructor(){
        owner = msg.sender;
    }

    modifier isOwner(){
        require(msg.sender == owner);
        _;
    }

    function approve(address _spender, uint _amount) public returns (bool success) {
        allowances[msg.sender][_spender] = _amount;
        return true;
    }

    function transferFrom(address _from, address to, uint _value) public returns (bool success){
        uint allowance = allowances[_from][msg.sender];
        require(allowance >= _value);

        uint balance = balances[_from];
        require(balance >= _value);

        balances[_from] -= _value;
        balances[to] += _value;
        allowances[_from][msg.sender] -= _value;

        return true;
    }

    // mint allow only owner
    function mint(uint _amount) public isOwner{
        nik += _amount;
        balances[msg.sender] += _amount;
    }

    // mintTo allow only owner
    function mintTo(uint _amount, address recieptent) public  isOwner{
        nik += _amount;
        balances[recieptent] += _amount;
    }
    // transfer allow all 
    function transfer(uint _amount, address reciptent) public {
        balances[msg.sender] -= _amount;
        balances[reciptent] += _amount;
    }

    function getBalance() public  view returns (uint){
        return balances[msg.sender];
    }

    function burn(uint _amount) public {
        balances[msg.sender] -= _amount;
        nik -= _amount;
    }
}