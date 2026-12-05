import LeanVerify.Correctness
namespace LeanVerify
def physicx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (physicx_kitMint physicx_kitInit 2 (2 * physicx_kitUnitCostWei)).isSome = true := by decide
example : physicx_kitMint { physicx_kitInit with locked := 2 } 1 physicx_kitUnitCostWei = none := by decide
example : physicx_kitAcceptOwner physicx_kitInit 0 = none := by decide
end LeanVerify
