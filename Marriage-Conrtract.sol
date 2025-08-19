// SPDX-License-Identifier: MIT

pragma solidity ^0.8.30;

contract HelloWorld {
    address wife ;
    address husband ;
    uint public dowry;

    bool public husbandConfirmed;
    bool public wifeConfirmed;
    bool public married = false ;

    event MarriageCelebrated(address husband , address wife , uint dowry);
    event MarriageConfirmed(address indexed husband, address indexed wife);
    event MarriageEnded(address indexed husband, address indexed wife);

    function registerMarriage(address _wife) external payable {
        require(!married, "Marriage already registered");
        require(msg.value > 0, "Dowry must be sent");

        husband = msg.sender;
        wife = _wife;
        dowry = msg.value;
        husbandConfirmed = true;
        married = true;

        emit MarriageCelebrated(husband, wife, dowry);
    }

    function confirmMarriage() external {
        require(msg.sender == wife , "Only wife can confirm");
        wifeConfirmed = true ;
        married = husbandConfirmed && wifeConfirmed ;
        if(married){
            emit MarriageConfirmed(husband, wife);
        }
    }

    function endMarriage() external{
        require(msg.sender== husband || msg.sender == wife , "only wife and husband can end  marriage");
        married = false ;
        emit MarriageEnded(husband,wife);
    }
    
    function getDetails()external view returns(address ,address , uint,bool){
        return(husband,wife,dowry,married);
    }


}
