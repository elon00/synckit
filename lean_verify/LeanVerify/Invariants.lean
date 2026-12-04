import LeanVerify.Transitions
namespace LeanVerify
def synckitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= synckitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
