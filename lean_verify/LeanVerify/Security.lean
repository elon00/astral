import LeanVerify.Invariants
namespace LeanVerify
theorem astral_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : astralMint st amt val = none := by
  simp [astralMint, hLock]

theorem astral_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * astralUnitCostWei) : astralMint st amt val = none := by
  unfold astralMint
  simp [Nat.not_le_of_lt hUnder]

theorem astral_zero_owner_rejected (st : ContractState) :
    astralAcceptOwner st 0 = none := by
  simp [astralAcceptOwner]
end LeanVerify
