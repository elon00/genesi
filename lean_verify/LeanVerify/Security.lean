import LeanVerify.Invariants
namespace LeanVerify
theorem genesi_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : genesiMint st amt val = none := by
  simp [genesiMint, hLock]

theorem genesi_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * genesiUnitCostWei) : genesiMint st amt val = none := by
  unfold genesiMint
  simp [Nat.not_le_of_lt hUnder]

theorem genesi_zero_owner_rejected (st : ContractState) :
    genesiAcceptOwner st 0 = none := by
  simp [genesiAcceptOwner]
end LeanVerify
