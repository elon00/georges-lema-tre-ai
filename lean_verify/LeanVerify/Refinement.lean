import LeanVerify.Correctness
namespace LeanVerify
def georges_lema_tre_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (georges_lema_tre_aiDisburse georges_lema_tre_aiInitReserve 7 200).isSome = true := by decide
example : georges_lema_tre_aiDisburse georges_lema_tre_aiInitReserve 9 200 = none := by decide
example : georges_lema_tre_aiDisburse georges_lema_tre_aiInitReserve 7 600 = none := by decide
end LeanVerify
