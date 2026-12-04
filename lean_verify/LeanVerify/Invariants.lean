import LeanVerify.Transitions
namespace LeanVerify
def caucusSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= caucusMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
