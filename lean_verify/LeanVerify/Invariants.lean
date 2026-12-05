import LeanVerify.Transitions
namespace LeanVerify
def kyber_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kyber_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
