import LeanVerify.Invariants
namespace LeanVerify
theorem manticore_poison_detector_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : manticore_poison_detectorMint st amt val = none := by
  simp [manticore_poison_detectorMint, hLock]

theorem manticore_poison_detector_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * manticore_poison_detectorUnitCostWei) : manticore_poison_detectorMint st amt val = none := by
  unfold manticore_poison_detectorMint
  simp [Nat.not_le_of_lt hUnder]

theorem manticore_poison_detector_zero_owner_rejected (st : ContractState) :
    manticore_poison_detectorAcceptOwner st 0 = none := by
  simp [manticore_poison_detectorAcceptOwner]
end LeanVerify
