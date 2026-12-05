-- Grounded in pensionsahayak-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def pensionsahayak_aiQuotaCap : Nat := 10000
def pensionsahayak_aiEpochUnit : Nat := 100000
inductive PensionsahayakAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
