// SPDX-License-Identifier: MIT
pragma solidity >= 0.8.2 < 0.9.0;
import "./vehicle.sol";

contract car is Vehicle{
    uint numWheels;

    constructor(string memory _brand, uint _numWheels) Vehicle(_brand){
        numWheels = _numWheels;
    }

    function description() public pure  override returns (string memory){
        return "Overriden function";
    }

}