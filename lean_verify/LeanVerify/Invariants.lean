import LeanVerify.Transitions
namespace LeanVerify
def calabi_yau_manifold_cryptoSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= calabi_yau_manifold_cryptoMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
