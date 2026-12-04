import LeanVerify.Transitions
namespace LeanVerify
def punchSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= punchMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
