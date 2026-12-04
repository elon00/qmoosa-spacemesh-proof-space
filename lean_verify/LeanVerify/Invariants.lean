import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_spacemesh_proof_spaceSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_spacemesh_proof_spaceMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
