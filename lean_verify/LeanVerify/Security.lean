import LeanVerify.Invariants
namespace LeanVerify
theorem physicx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : physicx_kitMint st amt val = none := by
  simp [physicx_kitMint, hLock]

theorem physicx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * physicx_kitUnitCostWei) : physicx_kitMint st amt val = none := by
  unfold physicx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem physicx_kit_zero_owner_rejected (st : ContractState) :
    physicx_kitAcceptOwner st 0 = none := by
  simp [physicx_kitAcceptOwner]
end LeanVerify
