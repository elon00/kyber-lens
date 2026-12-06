import LeanVerify.Correctness
namespace LeanVerify
def kyber_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kyber_lensMint kyber_lensInit 2 (2 * kyber_lensUnitCostWei)).isSome = true := by decide
example : kyber_lensMint { kyber_lensInit with locked := 2 } 1 kyber_lensUnitCostWei = none := by decide
example : kyber_lensAcceptOwner kyber_lensInit 0 = none := by decide
end LeanVerify
