import LeanVerify.Invariants
namespace LeanVerify
theorem multinet_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : multinet_kitMint st amt val = none := by
  simp [multinet_kitMint, hLock]

theorem multinet_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * multinet_kitUnitCostWei) : multinet_kitMint st amt val = none := by
  unfold multinet_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem multinet_kit_zero_owner_rejected (st : ContractState) :
    multinet_kitAcceptOwner st 0 = none := by
  simp [multinet_kitAcceptOwner]
end LeanVerify
