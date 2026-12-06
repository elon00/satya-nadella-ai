import LeanVerify.Invariants
namespace LeanVerify
theorem satya_nadella_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : satya_nadella_aiMint st amt val = none := by
  simp [satya_nadella_aiMint, hLock]

theorem satya_nadella_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * satya_nadella_aiUnitCostWei) : satya_nadella_aiMint st amt val = none := by
  unfold satya_nadella_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem satya_nadella_ai_zero_owner_rejected (st : ContractState) :
    satya_nadella_aiAcceptOwner st 0 = none := by
  simp [satya_nadella_aiAcceptOwner]
end LeanVerify
