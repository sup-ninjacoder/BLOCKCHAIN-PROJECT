// SPDX-License-Identifier: MIT
pragma solidity ^0.8.7;

contract dating {

    mapping(address => bytes32) private user;
    mapping(address => mapping(address => bool)) private likes;

    function register(string calldata data) external {
        user[msg.sender] = keccak256(abi.encodePacked(data));
    }

    function like(address other) external {
        require(other != msg.sender, "No self like");
        require(user[msg.sender] != bytes32(0), "Register first");
        require(user[other] != bytes32(0), "Other not registered");

        likes[msg.sender][other] = true;
    }

    function isMatch(address a, address b) external view returns (bool) {
        return likes[a][b] && likes[b][a];
    }
}
