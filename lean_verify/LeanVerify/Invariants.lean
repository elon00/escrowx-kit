import LeanVerify.Transitions
namespace LeanVerify
def escrowx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= escrowx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
