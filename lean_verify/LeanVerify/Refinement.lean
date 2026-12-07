import LeanVerify.Correctness
namespace LeanVerify
def gorgon_static_analyzerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gorgon_static_analyzerMint gorgon_static_analyzerInit 2 (2 * gorgon_static_analyzerUnitCostWei)).isSome = true := by decide
example : gorgon_static_analyzerMint { gorgon_static_analyzerInit with locked := 2 } 1 gorgon_static_analyzerUnitCostWei = none := by decide
example : gorgon_static_analyzerAcceptOwner gorgon_static_analyzerInit 0 = none := by decide
end LeanVerify
