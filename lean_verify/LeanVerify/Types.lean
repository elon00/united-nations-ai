-- Grounded in united-nations-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def united_nations_aiUnitCostWei : Nat := 1
def united_nations_aiMaxCap : Nat := 10000
def united_nations_aiDecimals : Nat := 9
inductive UnitedNationsAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
