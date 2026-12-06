import LeanVerify.Invariants
namespace LeanVerify
theorem united_nations_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : united_nations_aiMint st amt val = none := by
  simp [united_nations_aiMint, hLock]

theorem united_nations_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * united_nations_aiUnitCostWei) : united_nations_aiMint st amt val = none := by
  unfold united_nations_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem united_nations_ai_zero_owner_rejected (st : ContractState) :
    united_nations_aiAcceptOwner st 0 = none := by
  simp [united_nations_aiAcceptOwner]
end LeanVerify
