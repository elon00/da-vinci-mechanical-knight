import LeanVerify.Transitions
namespace LeanVerify
def da_vinci_mechanical_knightSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= da_vinci_mechanical_knightMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
