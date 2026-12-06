-- Grounded in tum-shor-defense-ai (contracts/TUMSHORProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def tum_shor_defense_aiUnitCostWei : Nat := 100000
def tum_shor_defense_aiMaxCap : Nat := 10000
def tum_shor_defense_aiDecimals : Nat := 9
inductive TumShorDefenseAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
