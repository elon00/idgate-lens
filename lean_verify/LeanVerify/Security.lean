import LeanVerify.Invariants
namespace LeanVerify
theorem idgate_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : idgate_lensMint st amt val = none := by
  simp [idgate_lensMint, hLock]

theorem idgate_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * idgate_lensUnitCostWei) : idgate_lensMint st amt val = none := by
  unfold idgate_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem idgate_lens_zero_owner_rejected (st : ContractState) :
    idgate_lensAcceptOwner st 0 = none := by
  simp [idgate_lensAcceptOwner]
end LeanVerify
