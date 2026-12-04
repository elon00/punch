-- Grounded in punch (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def punchUnitCostWei : Nat := 1
def punchMaxCap : Nat := 10000
def punchDecimals : Nat := 9
inductive PunchErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
