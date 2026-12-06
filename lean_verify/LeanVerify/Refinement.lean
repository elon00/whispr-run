import LeanVerify.Correctness
namespace LeanVerify
def whispr_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (whispr_runMint whispr_runInit 2 (2 * whispr_runUnitCostWei)).isSome = true := by decide
example : whispr_runMint { whispr_runInit with locked := 2 } 1 whispr_runUnitCostWei = none := by decide
example : whispr_runAcceptOwner whispr_runInit 0 = none := by decide
end LeanVerify
