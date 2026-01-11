// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.26;

contract LibraryManagement {
    struct book {
        string title;
        uint Id;
        User[] users;
    
    }
 struct User{
    string name;
    address walletAddress;
 }
 User[] public users;

 mapping (string=>book) public books;

 uint public totalnumberofbooks;
 uint public totalnumberofusers;


 function addBook( string memory _title, uint _Id )  external {
  book storage newbook = books[_title];
 newbook.title  = _title;
 newbook.Id= _Id;
 totalnumberofbooks +=15;
 
 }

 function borrowBook(uint _Id) external{

 }

function returnBook (string memory _title) external {
    delete books[_title];
}

function getBorrowers( string memory _title, string memory _name, address _walletAddress) external {
   User memory newUser = User (_name, _walletAddress ) ; 
   book storage newbook = books[_title];
   newbook.users.push(newUser);}

function viewBorrowers(string memory _name) external {}

}
 

