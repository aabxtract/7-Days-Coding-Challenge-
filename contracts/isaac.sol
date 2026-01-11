// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract calculator {
    
    uint public result;
    
    function add(uint a, uint b) external 
    returns ( uint) {
    result= a+b;
    return result;
    }

    function sub(uint b) external view returns (uint) {
    return result - b;
    }

    function mul(uint a) external view returns (uint) {
    return a* result;
    }
}