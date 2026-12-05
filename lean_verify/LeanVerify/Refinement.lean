import LeanVerify.Correctness
namespace LeanVerify
def claude_bernard_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (claude_bernard_aiDisburse claude_bernard_aiInitReserve 7 200).isSome = true := by decide
example : claude_bernard_aiDisburse claude_bernard_aiInitReserve 9 200 = none := by decide
example : claude_bernard_aiDisburse claude_bernard_aiInitReserve 7 600 = none := by decide
end LeanVerify
