-- Grounded in physicx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def physicx_kitUnitCostWei : Nat := 100000
def physicx_kitMaxCap : Nat := 10000
def physicx_kitDecimals : Nat := 18
inductive PhysicxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
