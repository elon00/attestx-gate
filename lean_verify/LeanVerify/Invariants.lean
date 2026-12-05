import LeanVerify.Transitions
namespace LeanVerify
def attestx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= attestx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
