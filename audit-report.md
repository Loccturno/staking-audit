# SimpleStaking Contract — Audit Report

## Contract Overview
A staking contract allowing users to deposit ETH, earn time-based rewards, 
and withdraw their stake with accrued rewards.

---

## Findings

### [CRITICAL-01] Missing Access Control on setRewardRate()
**Severity:** Critical  
**Description:**   Anyone can change the rewardRate.
**Impact:** Protocol drained.
**Fix:** Add require(msg.sender == owner, "Not owner");

### [CRITICAL-02] No Funding Mechanism for Rewards
**Severity:** Critical  
**Description:** No function for depositing funds for paying the interest
**Impact:** Bank run incident.
**Fix:** Add deposit function for admin.

### [CRITICAL-03] Broken Reward Calculation
**Severity:** Critical  
**Description:** The reward formula multiplies amount × rate × time(seconds) 
and only divides by 100, with no division by time period.  
**Impact:** Huge interest paid
**Fix:** Change reward = (amount * rate * time) / 100 with 
reward = (amount * rate * time) / (100 * 365 days)

### [HIGH-01] Stake Time Reset Loses Accumulated Rewards
**Severity:** High  
**Description:** If you make a new stake, you reset the timer for your previous stake.
**Impact:** If you make another staking incident you end up losing the interest
for the period you have already staked.
**Fix:** Fix: Calculate and store pending rewards before resetting stakeTime, 
or track rewards separately per stake. 

### [MEDIUM-01] State Update After External Call in emergencyWithdraw()
**Severity:** Medium  
**Description:** State should be updated BEFORE sending the funds.
**Impact:** If owner address is a malicious contract, could re-enter; 
also violates CEI pattern best practice.
**Fix:** Change the order of updating totalstaked and owner call.

---

## Summary
| ID | Severity | Title |
|----|----------|-------|
| CRITICAL-01 | Critical | setRewardRate no access control |
| CRITICAL-02 | Critical | No reward funding mechanism |
| CRITICAL-03 | Critical | Broken reward math |
| HIGH-01 | High | Stake time reset on re-stake |
| MEDIUM-01 | Medium | State update after call in emergencyWithdraw |
