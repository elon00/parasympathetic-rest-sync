import LeanVerify.Invariants
namespace LeanVerify
theorem parasympathetic_rest_sync_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : parasympathetic_rest_syncMint st amt val = none := by
  simp [parasympathetic_rest_syncMint, hLock]

theorem parasympathetic_rest_sync_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * parasympathetic_rest_syncUnitCostWei) : parasympathetic_rest_syncMint st amt val = none := by
  unfold parasympathetic_rest_syncMint
  simp [Nat.not_le_of_lt hUnder]

theorem parasympathetic_rest_sync_zero_owner_rejected (st : ContractState) :
    parasympathetic_rest_syncAcceptOwner st 0 = none := by
  simp [parasympathetic_rest_syncAcceptOwner]
end LeanVerify
