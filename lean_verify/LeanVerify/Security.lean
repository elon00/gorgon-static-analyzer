import LeanVerify.Invariants
namespace LeanVerify
theorem gorgon_static_analyzer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gorgon_static_analyzerMint st amt val = none := by
  simp [gorgon_static_analyzerMint, hLock]

theorem gorgon_static_analyzer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gorgon_static_analyzerUnitCostWei) : gorgon_static_analyzerMint st amt val = none := by
  unfold gorgon_static_analyzerMint
  simp [Nat.not_le_of_lt hUnder]

theorem gorgon_static_analyzer_zero_owner_rejected (st : ContractState) :
    gorgon_static_analyzerAcceptOwner st 0 = none := by
  simp [gorgon_static_analyzerAcceptOwner]
end LeanVerify
