import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_spacemesh_proof_space_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_spacemesh_proof_spaceMint st amt val = none := by
  simp [qmoosa_spacemesh_proof_spaceMint, hLock]

theorem qmoosa_spacemesh_proof_space_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_spacemesh_proof_spaceUnitCostWei) : qmoosa_spacemesh_proof_spaceMint st amt val = none := by
  unfold qmoosa_spacemesh_proof_spaceMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_spacemesh_proof_space_zero_owner_rejected (st : ContractState) :
    qmoosa_spacemesh_proof_spaceAcceptOwner st 0 = none := by
  simp [qmoosa_spacemesh_proof_spaceAcceptOwner]
end LeanVerify
