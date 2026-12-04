import LeanVerify.Correctness
namespace LeanVerify
def genesiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (genesiMint genesiInit 2 (2 * genesiUnitCostWei)).isSome = true := by decide
example : genesiMint { genesiInit with locked := 2 } 1 genesiUnitCostWei = none := by decide
example : genesiAcceptOwner genesiInit 0 = none := by decide
end LeanVerify
