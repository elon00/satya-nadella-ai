-- Grounded in satya-nadella-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def satya_nadella_aiUnitCostWei : Nat := 1
def satya_nadella_aiMaxCap : Nat := 10000
def satya_nadella_aiDecimals : Nat := 9
inductive SatyaNadellaAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
