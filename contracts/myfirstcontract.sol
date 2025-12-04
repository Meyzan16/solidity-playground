// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MyfirstContract {
    //state variable 
    string private message;
    
    //event (untuk log)
    event MessageChanged(string oldMessage , string newMessage);

    //constructor ( jlan sekali saat deploy )
    constructor(string memory _initialMessage) {
        message = _initialMessage;
    }

    // read oonly function (view)
    function getMessage() external  view returns (string memory) {
        return message ;
    }

    // function yang mengubah state
    function setMessage(string memory _newMessage) external  {
        string memory old = message ;
        message = _newMessage;
        emit MessageChanged(old, _newMessage);
    }

}