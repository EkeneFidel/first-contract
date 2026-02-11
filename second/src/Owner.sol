// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.0;

import {console} from "forge-std/console.sol";

contract Owner {
    address private owner;

    event OwnerSet(address indexed oldOwner, address indexed newOwner);

    modifier isOwner() {
        _checkOwner();
        _;
    }

    constructor() {
        console.log("Owner contract deployed by:", msg.sender);
        owner = msg.sender;
        emit OwnerSet(address(0), owner);
    }

    function _checkOwner() internal view {
        require(msg.sender == owner, "Caller is not owner");
    }

    function changeOwner(address newOwner) public isOwner {
        require(newOwner != address(0), "New owner is zero address");
        emit OwnerSet(owner, newOwner);
        owner = newOwner;
    }

    function getOwner() external view returns (address) {
        return owner;
    }
}
