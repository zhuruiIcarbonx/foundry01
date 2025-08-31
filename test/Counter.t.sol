// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {Counter} from "../src/Counter.sol";
import {console2} from "forge-std/console2.sol";
// import {Strings} from "@openzeppelin/contracts/utils/Strings.sol";

contract CounterTest is Test {
    Counter public counter;

    function setUp() public {
        counter = new Counter();
        counter.setNumber(0);
        counter.setAB(5, 3);
    }

    function test_Increment() public {
        counter.increment();
        assertEq(counter.number(), 1);
    }

    function testFuzz_SetNumber(uint256 x) public {
        emit log("hello world");
        console2.log("number is :", counter.number());
        counter.setNumber(x);
        assertEq(counter.number(), x);
    }

    function test_Add() public {
        uint256 c = counter.add(5, 3);
        assertEq(c, 8);
    }

    function test_Minus() public {
        uint256 c = counter.minus(5, 3);
        assertEq(c, 2);
    }

    function test_AddNull() public {
        uint256 c = counter.add();
        assertEq(c, 8);
    }

    function test_MinusNull() public {
        uint256 c = counter.minus();
        assertEq(c, 2);
        assertEq(address(counter), address(0x5615dEB798BB3E4dFa0139dFa1b3D433Cc23b72f));
    }
}
