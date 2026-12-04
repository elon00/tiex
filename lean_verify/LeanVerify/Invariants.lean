import LeanVerify.Transitions
namespace LeanVerify
def tiexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tiexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
