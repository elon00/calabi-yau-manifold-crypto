import LeanVerify.State
namespace LeanVerify
def calabi_yau_manifold_cryptoMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * calabi_yau_manifold_cryptoUnitCostWei then none
  else if st.totalSupply + amount > calabi_yau_manifold_cryptoMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def calabi_yau_manifold_cryptoAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
