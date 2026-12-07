-- Grounded in calabi-yau-manifold-crypto (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def calabi_yau_manifold_cryptoUnitCostWei : Nat := 100000
def calabi_yau_manifold_cryptoMaxCap : Nat := 10000
def calabi_yau_manifold_cryptoDecimals : Nat := 18
inductive CalabiYauManifoldCryptoErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
