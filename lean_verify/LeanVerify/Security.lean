import LeanVerify.Invariants
namespace LeanVerify
theorem aurum_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : aurumMint st amt val = none := by
  simp [aurumMint, hLock]

theorem aurum_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * aurumUnitCostWei) : aurumMint st amt val = none := by
  unfold aurumMint
  simp [Nat.not_le_of_lt hUnder]

theorem aurum_zero_owner_rejected (st : ContractState) :
    aurumAcceptOwner st 0 = none := by
  simp [aurumAcceptOwner]
end LeanVerify
