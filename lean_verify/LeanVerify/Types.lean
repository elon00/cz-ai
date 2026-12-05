-- Grounded in cz-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def cz_aiUnitCostWei : Nat := 1
def cz_aiMaxCap : Nat := 10000
def cz_aiDecimals : Nat := 9
inductive CzAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
