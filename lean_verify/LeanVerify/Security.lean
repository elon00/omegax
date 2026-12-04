import LeanVerify.Invariants
namespace LeanVerify
theorem omegax_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : omegaxMint st amt val = none := by
  simp [omegaxMint, hLock]

theorem omegax_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * omegaxUnitCostWei) : omegaxMint st amt val = none := by
  unfold omegaxMint
  simp [Nat.not_le_of_lt hUnder]

theorem omegax_zero_owner_rejected (st : ContractState) :
    omegaxAcceptOwner st 0 = none := by
  simp [omegaxAcceptOwner]
end LeanVerify
