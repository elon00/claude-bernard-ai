import LeanVerify.Invariants
namespace LeanVerify
theorem claude_bernard_ai_curve_price_nonzero (supply : Nat) :
    claude_bernard_aiCurvePrice supply > 0 := by
  unfold claude_bernard_aiCurvePrice claude_bernard_aiInitialPrice
  omega

theorem claude_bernard_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : claude_bernard_aiDisburse st caller amt = none := by
  simp [claude_bernard_aiDisburse, hAuth]

theorem claude_bernard_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : claude_bernard_aiDisburse st caller amt = none := by
  unfold claude_bernard_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
