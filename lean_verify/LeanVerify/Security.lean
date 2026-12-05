import LeanVerify.Invariants
namespace LeanVerify
theorem doraemon_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : doraemon_aiMint st amt val = none := by
  simp [doraemon_aiMint, hLock]

theorem doraemon_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * doraemon_aiUnitCostWei) : doraemon_aiMint st amt val = none := by
  unfold doraemon_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem doraemon_ai_zero_owner_rejected (st : ContractState) :
    doraemon_aiAcceptOwner st 0 = none := by
  simp [doraemon_aiAcceptOwner]
end LeanVerify
