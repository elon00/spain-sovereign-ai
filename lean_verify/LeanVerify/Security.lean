import LeanVerify.Invariants
namespace LeanVerify
theorem spain_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : spain_sovereign_aiExecute st n c sig = none := by
  simp [spain_sovereign_aiExecute, hP]

theorem spain_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    spain_sovereign_aiExecute st n c false = none := by
  simp [spain_sovereign_aiExecute]

theorem spain_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : spain_sovereign_aiExecute st n c sig = none := by
  unfold spain_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
