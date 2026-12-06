import LeanVerify.Invariants
namespace LeanVerify
theorem kyrgyzstan_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : kyrgyzstan_sovereign_aiExecute st n c sig = none := by
  simp [kyrgyzstan_sovereign_aiExecute, hP]

theorem kyrgyzstan_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    kyrgyzstan_sovereign_aiExecute st n c false = none := by
  simp [kyrgyzstan_sovereign_aiExecute]

theorem kyrgyzstan_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : kyrgyzstan_sovereign_aiExecute st n c sig = none := by
  unfold kyrgyzstan_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
