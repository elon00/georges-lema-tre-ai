import LeanVerify.Transitions
namespace LeanVerify
def georges_lema_tre_aiCurvePrice (supply : Nat) : Nat :=
  georges_lema_tre_aiInitialPrice + georges_lema_tre_aiSlope * supply
end LeanVerify
