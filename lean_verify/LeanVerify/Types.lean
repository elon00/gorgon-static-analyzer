-- Grounded in gorgon-static-analyzer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gorgon_static_analyzerUnitCostWei : Nat := 100000
def gorgon_static_analyzerMaxCap : Nat := 10000
def gorgon_static_analyzerDecimals : Nat := 18
inductive GorgonStaticAnalyzerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
