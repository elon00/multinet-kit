import LeanVerify.Transitions
namespace LeanVerify
def multinet_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= multinet_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
