import LeanVerify.Correctness
namespace LeanVerify
def calabi_yau_manifold_cryptoInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (calabi_yau_manifold_cryptoMint calabi_yau_manifold_cryptoInit 2 (2 * calabi_yau_manifold_cryptoUnitCostWei)).isSome = true := by decide
example : calabi_yau_manifold_cryptoMint { calabi_yau_manifold_cryptoInit with locked := 2 } 1 calabi_yau_manifold_cryptoUnitCostWei = none := by decide
example : calabi_yau_manifold_cryptoAcceptOwner calabi_yau_manifold_cryptoInit 0 = none := by decide
end LeanVerify
