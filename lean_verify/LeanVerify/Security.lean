import LeanVerify.Invariants
namespace LeanVerify
theorem synckit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : synckitMint st amt val = none := by
  simp [synckitMint, hLock]

theorem synckit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * synckitUnitCostWei) : synckitMint st amt val = none := by
  unfold synckitMint
  simp [Nat.not_le_of_lt hUnder]

theorem synckit_zero_owner_rejected (st : ContractState) :
    synckitAcceptOwner st 0 = none := by
  simp [synckitAcceptOwner]
end LeanVerify
