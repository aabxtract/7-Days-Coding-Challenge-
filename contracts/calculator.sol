// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract Calculator{

    uint public result;
    
    function add(uint a, uint b) public returns(uint){
        result = a + b;
        return result;
    
    }

    function sub(uint c) public view returns(uint){
        return result - c;
    }
        

    function mul(uint d) public view returns(uint){
        return result * d;
    }

}