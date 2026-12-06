import LeanVerify.Invariants
namespace LeanVerify
theorem kyber_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kyber_lensMint st amt val = none := by
  simp [kyber_lensMint, hLock]

theorem kyber_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kyber_lensUnitCostWei) : kyber_lensMint st amt val = none := by
  unfold kyber_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem kyber_lens_zero_owner_rejected (st : ContractState) :
    kyber_lensAcceptOwner st 0 = none := by
  simp [kyber_lensAcceptOwner]
end LeanVerify
