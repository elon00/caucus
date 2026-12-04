-- Grounded in caucus (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def caucusUnitCostWei : Nat := 1
def caucusMaxCap : Nat := 10000
def caucusDecimals : Nat := 9
inductive CaucusErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
