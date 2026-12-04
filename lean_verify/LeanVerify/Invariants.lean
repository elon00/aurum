import LeanVerify.Transitions
namespace LeanVerify
def aurumSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= aurumMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
