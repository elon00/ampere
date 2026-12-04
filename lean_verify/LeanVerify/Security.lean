import LeanVerify.Invariants
namespace LeanVerify
theorem ampere_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ampereMint st amt val = none := by
  simp [ampereMint, hLock]

theorem ampere_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ampereUnitCostWei) : ampereMint st amt val = none := by
  unfold ampereMint
  simp [Nat.not_le_of_lt hUnder]

theorem ampere_zero_owner_rejected (st : ContractState) :
    ampereAcceptOwner st 0 = none := by
  simp [ampereAcceptOwner]
end LeanVerify
