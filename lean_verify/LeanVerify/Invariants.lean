import LeanVerify.Transitions
namespace LeanVerify
def genesiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= genesiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
