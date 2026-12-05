import LeanVerify.Transitions
namespace LeanVerify
def kudos_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kudos_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
