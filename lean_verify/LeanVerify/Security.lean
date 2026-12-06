import LeanVerify.Invariants
namespace LeanVerify
theorem calabi_yau_manifold_crypto_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : calabi_yau_manifold_cryptoMint st amt val = none := by
  simp [calabi_yau_manifold_cryptoMint, hLock]

theorem calabi_yau_manifold_crypto_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * calabi_yau_manifold_cryptoUnitCostWei) : calabi_yau_manifold_cryptoMint st amt val = none := by
  unfold calabi_yau_manifold_cryptoMint
  simp [Nat.not_le_of_lt hUnder]

theorem calabi_yau_manifold_crypto_zero_owner_rejected (st : ContractState) :
    calabi_yau_manifold_cryptoAcceptOwner st 0 = none := by
  simp [calabi_yau_manifold_cryptoAcceptOwner]
end LeanVerify
