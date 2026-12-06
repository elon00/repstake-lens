-- Grounded in repstake-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def repstake_lensUnitCostWei : Nat := 100000
def repstake_lensMaxCap : Nat := 10000
def repstake_lensDecimals : Nat := 18
inductive RepstakeLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
