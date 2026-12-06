import LeanVerify.Correctness
namespace LeanVerify
def multinet_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (multinet_kitMint multinet_kitInit 2 (2 * multinet_kitUnitCostWei)).isSome = true := by decide
example : multinet_kitMint { multinet_kitInit with locked := 2 } 1 multinet_kitUnitCostWei = none := by decide
example : multinet_kitAcceptOwner multinet_kitInit 0 = none := by decide
end LeanVerify
