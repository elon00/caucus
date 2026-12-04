import LeanVerify.Correctness
namespace LeanVerify
def caucusInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (caucusMint caucusInit 2 (2 * caucusUnitCostWei)).isSome = true := by decide
example : caucusMint { caucusInit with locked := 2 } 1 caucusUnitCostWei = none := by decide
example : caucusAcceptOwner caucusInit 0 = none := by decide
end LeanVerify
