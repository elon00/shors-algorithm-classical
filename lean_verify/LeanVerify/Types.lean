-- Grounded in shors-algorithm-classical (examples/01_gcd_foundation.py, examples/02_modular_arithmetic.py, examples/03_continued_fractions.py, examples/04_period_finding.py)
namespace LeanVerify
def shors_algorithm_classicalQuotaCap : Nat := 10000
def shors_algorithm_classicalEpochUnit : Nat := 100000
inductive ShorsAlgorithmClassicalStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
