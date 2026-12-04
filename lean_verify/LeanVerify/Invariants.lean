import LeanVerify.Transitions
namespace LeanVerify
def omegaxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= omegaxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
