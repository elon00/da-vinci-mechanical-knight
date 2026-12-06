import LeanVerify.Invariants
namespace LeanVerify
theorem da_vinci_mechanical_knight_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : da_vinci_mechanical_knightMint st amt val = none := by
  simp [da_vinci_mechanical_knightMint, hLock]

theorem da_vinci_mechanical_knight_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * da_vinci_mechanical_knightUnitCostWei) : da_vinci_mechanical_knightMint st amt val = none := by
  unfold da_vinci_mechanical_knightMint
  simp [Nat.not_le_of_lt hUnder]

theorem da_vinci_mechanical_knight_zero_owner_rejected (st : ContractState) :
    da_vinci_mechanical_knightAcceptOwner st 0 = none := by
  simp [da_vinci_mechanical_knightAcceptOwner]
end LeanVerify
