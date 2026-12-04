import LeanVerify.Invariants
namespace LeanVerify
theorem punch_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : punchMint st amt val = none := by
  simp [punchMint, hLock]

theorem punch_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * punchUnitCostWei) : punchMint st amt val = none := by
  unfold punchMint
  simp [Nat.not_le_of_lt hUnder]

theorem punch_zero_owner_rejected (st : ContractState) :
    punchAcceptOwner st 0 = none := by
  simp [punchAcceptOwner]
end LeanVerify
