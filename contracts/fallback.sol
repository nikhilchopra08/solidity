// SPDX-License-Identifier: MIT
pragma solidity ^0.8.2;

contract Fallback{
    event FallbackCalled();

    function sum() public pure returns (uint256) {
        return 1;
    }

    fallback() external { 
        emit FallbackCalled();
    }
}