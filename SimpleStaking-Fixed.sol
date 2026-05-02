// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleStaking {
    address public owner;
    mapping(address => uint256) public stakedAmount;
    mapping(address => uint256) public stakeTime;
    mapping(address => uint256) public pendingRewards;
    uint256 public rewardRate = 10; // 10% reward
    uint256 public totalStaked;

    constructor() {
        owner = msg.sender;
    }

    function stake() external payable {
        require(msg.value > 0, "Must stake something");
        if (stakedAmount[msg.sender] > 0) {
        pendingRewards[msg.sender] += calculateReward(msg.sender);
    }

        stakedAmount[msg.sender] += msg.value;
        stakeTime[msg.sender] = block.timestamp;
        totalStaked += msg.value;
    }

    function calculateReward(address user) public view returns (uint256) {
        uint256 timeStaked = block.timestamp - stakeTime[user];
        return (stakedAmount[user] * rewardRate * timeStaked) / (100 * 365);
    }
    function deposit() external payable {
        require (msg.sender == owner, "Not owner");
        require(amount > 0, "No amount");

    function unstake() external {
        uint256 amount = stakedAmount[msg.sender];
        require(amount > 0, "Nothing staked");
        uint256 reward = calculateReward(msg.sender) + pendingRewards[msg.sender];
        pendingRewards[msg.sender] = 0;
        stakedAmount[msg.sender] = 0;
        totalStaked -= amount;
        (bool success, ) = msg.sender.call{value: amount + reward}("");
        require(success, "Transfer failed");
    }

    function setRewardRate(uint256 newRate) external {
        require(msg.sender == owner, "Not owner");
        rewardRate = newRate;
    }

    function emergencyWithdraw() external {
        require(msg.sender == owner, "Not owner");
        totalStaked = 0;
        (bool success, ) = owner.call{value: address(this).balance}("");
        require(success, "Transfer failed");
    }
}
