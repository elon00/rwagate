import LeanVerify.Correctness
namespace LeanVerify
def rwagateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rwagateMint rwagateInit 2 (2 * rwagateUnitCostWei)).isSome = true := by decide
example : rwagateMint { rwagateInit with locked := 2 } 1 rwagateUnitCostWei = none := by decide
example : rwagateAcceptOwner rwagateInit 0 = none := by decide
end LeanVerify
