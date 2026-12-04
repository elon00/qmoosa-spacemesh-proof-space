-- Grounded in qmoosa-spacemesh-proof-space (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_spacemesh_proof_spaceUnitCostWei : Nat := 100000
def qmoosa_spacemesh_proof_spaceMaxCap : Nat := 10000
def qmoosa_spacemesh_proof_spaceDecimals : Nat := 18
inductive QmoosaSpacemeshProofSpaceErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
