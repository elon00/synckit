import LeanVerify.Correctness
namespace LeanVerify
def synckitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (synckitMint synckitInit 2 (2 * synckitUnitCostWei)).isSome = true := by decide
example : synckitMint { synckitInit with locked := 2 } 1 synckitUnitCostWei = none := by decide
example : synckitAcceptOwner synckitInit 0 = none := by decide
end LeanVerify
