import LeanVerify.Correctness
namespace LeanVerify
def omegaxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (omegaxMint omegaxInit 2 (2 * omegaxUnitCostWei)).isSome = true := by decide
example : omegaxMint { omegaxInit with locked := 2 } 1 omegaxUnitCostWei = none := by decide
example : omegaxAcceptOwner omegaxInit 0 = none := by decide
end LeanVerify
