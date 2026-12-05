-- Grounded in doraemon-ai (contracts/DoraemonPocketRegistry.sol, src/main.rs, src/doraemon_gadget_service.py, tests/reality_check_harness.py)
namespace LeanVerify
def doraemon_aiUnitCostWei : Nat := 100000
def doraemon_aiMaxCap : Nat := 10000
def doraemon_aiDecimals : Nat := 9
inductive DoraemonAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
