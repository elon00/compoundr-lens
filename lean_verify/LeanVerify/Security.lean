import LeanVerify.Invariants
namespace LeanVerify
theorem compoundr_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : compoundr_lensMint st amt val = none := by
  simp [compoundr_lensMint, hLock]

theorem compoundr_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * compoundr_lensUnitCostWei) : compoundr_lensMint st amt val = none := by
  unfold compoundr_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem compoundr_lens_zero_owner_rejected (st : ContractState) :
    compoundr_lensAcceptOwner st 0 = none := by
  simp [compoundr_lensAcceptOwner]
end LeanVerify
