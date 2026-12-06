import LeanVerify.Correctness
namespace LeanVerify
def manticore_poison_detectorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (manticore_poison_detectorMint manticore_poison_detectorInit 2 (2 * manticore_poison_detectorUnitCostWei)).isSome = true := by decide
example : manticore_poison_detectorMint { manticore_poison_detectorInit with locked := 2 } 1 manticore_poison_detectorUnitCostWei = none := by decide
example : manticore_poison_detectorAcceptOwner manticore_poison_detectorInit 0 = none := by decide
end LeanVerify
