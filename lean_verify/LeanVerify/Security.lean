import LeanVerify.Invariants
namespace LeanVerify
theorem caucus_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : caucusMint st amt val = none := by
  simp [caucusMint, hLock]

theorem caucus_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * caucusUnitCostWei) : caucusMint st amt val = none := by
  unfold caucusMint
  simp [Nat.not_le_of_lt hUnder]

theorem caucus_zero_owner_rejected (st : ContractState) :
    caucusAcceptOwner st 0 = none := by
  simp [caucusAcceptOwner]
end LeanVerify
