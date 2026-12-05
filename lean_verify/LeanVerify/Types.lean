-- Grounded in synckit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def synckitUnitCostWei : Nat := 100000
def synckitMaxCap : Nat := 10000
def synckitDecimals : Nat := 18
inductive SynckitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
