import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_spacemesh_proof_spaceInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_spacemesh_proof_spaceMint qmoosa_spacemesh_proof_spaceInit 2 (2 * qmoosa_spacemesh_proof_spaceUnitCostWei)).isSome = true := by decide
example : qmoosa_spacemesh_proof_spaceMint { qmoosa_spacemesh_proof_spaceInit with locked := 2 } 1 qmoosa_spacemesh_proof_spaceUnitCostWei = none := by decide
example : qmoosa_spacemesh_proof_spaceAcceptOwner qmoosa_spacemesh_proof_spaceInit 0 = none := by decide
end LeanVerify
