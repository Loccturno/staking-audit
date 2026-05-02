// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleStaking {
    address public owner;
    mapping(address => uint256) public stakedAmount;
    mapping(address => uint256) public stakeTime;
    uint256 public rewardRate = 10; // 10% reward
    uint256 public totalStaked;

    constructor() {
        owner = msg.sender;
    }

    function stake() external payable {
        require(msg.value > 0, "Must stake something");
        stakedAmount[msg.sender] += msg.value;
        stakeTime[msg.sender] = block.timestamp;
        totalStaked += msg.value;
    }

    function calculateReward(address user) public view returns (uint256) {
        uint256 timeStaked = block.timestamp - stakeTime[user];
        return (stakedAmount[user] * rewardRate * timeStaked) / 100;
    }

    function unstake() external {
        uint256 amount = stakedAmount[msg.sender];
        require(amount > 0, "Nothing staked");
        uint256 reward = calculateReward(msg.sender);
        stakedAmount[msg.sender] = 0;
        totalStaked -= amount;
        (bool success, ) = msg.sender.call{value: amount + reward}("");
        require(success, "Transfer failed");
    }

    function setRewardRate(uint256 newRate) external {
        rewardRate = newRate;
    }

    function emergencyWithdraw() external {
        require(msg.sender == owner, "Not owner");
        (bool success, ) = owner.call{value: address(this).balance}("");
        require(success, "Transfer failed");
        totalStaked = 0;
    }
}
