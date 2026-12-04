import LeanVerify.Transitions
namespace LeanVerify
def socgateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= socgateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
