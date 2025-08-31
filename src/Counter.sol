// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

contract Counter {
    uint256 public number;
    uint256 public a;
    uint256 public b;

    function setNumber(uint256 newNumber) public {
        number = newNumber;
    }

    function increment() public {
        number++;
    }

    function setAB(uint256 _a, uint256 _b) public {
        a = _a;
        b = _b;
    }

    function add() public returns (uint256) {
        return a + b;
    }

    function minus() public returns (uint256) {
        return a - b;
    }

    function add(uint256 _a, uint256 _b) public returns (uint256) {
        return _a + _b;
    }

    function minus(uint256 _a, uint256 _b) public returns (uint256) {
        return _a - _b;
    }
}
