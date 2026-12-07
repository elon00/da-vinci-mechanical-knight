-- Grounded in da-vinci-mechanical-knight (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def da_vinci_mechanical_knightUnitCostWei : Nat := 100000
def da_vinci_mechanical_knightMaxCap : Nat := 10000
def da_vinci_mechanical_knightDecimals : Nat := 18
inductive DaVinciMechanicalKnightErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
