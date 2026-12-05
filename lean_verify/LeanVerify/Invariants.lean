import LeanVerify.Transitions
namespace LeanVerify
def darkpool_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= darkpool_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
