-- Grounded in manticore-poison-detector (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def manticore_poison_detectorUnitCostWei : Nat := 100000
def manticore_poison_detectorMaxCap : Nat := 10000
def manticore_poison_detectorDecimals : Nat := 18
inductive ManticorePoisonDetectorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
