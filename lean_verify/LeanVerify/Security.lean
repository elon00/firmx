import LeanVerify.Invariants
namespace LeanVerify
theorem firmx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : firmxMint st amt val = none := by
  simp [firmxMint, hLock]

theorem firmx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * firmxUnitCostWei) : firmxMint st amt val = none := by
  unfold firmxMint
  simp [Nat.not_le_of_lt hUnder]

theorem firmx_zero_owner_rejected (st : ContractState) :
    firmxAcceptOwner st 0 = none := by
  simp [firmxAcceptOwner]
end LeanVerify
