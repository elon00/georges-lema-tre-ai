import LeanVerify.Invariants
namespace LeanVerify
theorem georges_lema_tre_ai_curve_price_nonzero (supply : Nat) :
    georges_lema_tre_aiCurvePrice supply > 0 := by
  unfold georges_lema_tre_aiCurvePrice georges_lema_tre_aiInitialPrice
  omega

theorem georges_lema_tre_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : georges_lema_tre_aiDisburse st caller amt = none := by
  simp [georges_lema_tre_aiDisburse, hAuth]

theorem georges_lema_tre_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : georges_lema_tre_aiDisburse st caller amt = none := by
  unfold georges_lema_tre_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
