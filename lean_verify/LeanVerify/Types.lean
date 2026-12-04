-- Grounded in firmx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def firmxUnitCostWei : Nat := 1
def firmxMaxCap : Nat := 10000
def firmxDecimals : Nat := 9
inductive FirmxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
