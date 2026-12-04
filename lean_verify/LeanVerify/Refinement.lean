import LeanVerify.Correctness
namespace LeanVerify
def ampereInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ampereMint ampereInit 2 (2 * ampereUnitCostWei)).isSome = true := by decide
example : ampereMint { ampereInit with locked := 2 } 1 ampereUnitCostWei = none := by decide
example : ampereAcceptOwner ampereInit 0 = none := by decide
end LeanVerify
