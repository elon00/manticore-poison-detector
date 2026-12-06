import LeanVerify.Transitions
namespace LeanVerify
def manticore_poison_detectorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= manticore_poison_detectorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
