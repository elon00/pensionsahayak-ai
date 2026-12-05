import LeanVerify.Invariants
namespace LeanVerify
theorem pensionsahayak_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : pensionsahayak_aiExecute st n c sig = none := by
  simp [pensionsahayak_aiExecute, hP]

theorem pensionsahayak_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    pensionsahayak_aiExecute st n c false = none := by
  simp [pensionsahayak_aiExecute]

theorem pensionsahayak_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : pensionsahayak_aiExecute st n c sig = none := by
  unfold pensionsahayak_aiExecute
  rw [hSeen]
  simp
end LeanVerify
