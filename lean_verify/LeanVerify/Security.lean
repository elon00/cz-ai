import LeanVerify.Invariants
namespace LeanVerify
theorem cz_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cz_aiMint st amt val = none := by
  simp [cz_aiMint, hLock]

theorem cz_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cz_aiUnitCostWei) : cz_aiMint st amt val = none := by
  unfold cz_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem cz_ai_zero_owner_rejected (st : ContractState) :
    cz_aiAcceptOwner st 0 = none := by
  simp [cz_aiAcceptOwner]
end LeanVerify
