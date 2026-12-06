-- Grounded in multinet-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def multinet_kitUnitCostWei : Nat := 100000
def multinet_kitMaxCap : Nat := 10000
def multinet_kitDecimals : Nat := 18
inductive MultinetKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
