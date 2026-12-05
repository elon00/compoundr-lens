-- Grounded in compoundr-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def compoundr_lensUnitCostWei : Nat := 100000
def compoundr_lensMaxCap : Nat := 10000
def compoundr_lensDecimals : Nat := 18
inductive CompoundrLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
