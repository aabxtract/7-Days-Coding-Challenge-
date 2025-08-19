 
 // SPDX-License-Identifier: MIT
 pragma solidity ^0.8.30;

 contract Day1{
    string name;
    uint age;

    function Addname( string memory _name, uint _age) public{ 
        name = _name;
        age = _age;
    }
    
    function getName() public view returns(string memory){
        return name;
    }
    function getAge() public view returns(uint){
        return age;
    }
    
    }