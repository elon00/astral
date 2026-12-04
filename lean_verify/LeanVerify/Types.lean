-- Grounded in astral (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def astralUnitCostWei : Nat := 100000
def astralMaxCap : Nat := 10000
def astralDecimals : Nat := 18
inductive AstralErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
