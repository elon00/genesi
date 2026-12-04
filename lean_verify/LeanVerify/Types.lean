-- Grounded in genesi (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def genesiUnitCostWei : Nat := 1
def genesiMaxCap : Nat := 10000
def genesiDecimals : Nat := 9
inductive GenesiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
