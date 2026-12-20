-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler.ReactFiberTransition
-- Decompile time: 0.40 ms

local Parent_2 = script.Parent.Parent
local ReactCurrentBatchConfig = require(Parent_2.Shared).ReactSharedInternals.ReactCurrentBatchConfig

return {
    NoTransition = 0,
    requestCurrentTransition = function() -- Line: 20; upvalues: ReactCurrentBatchConfig (val)
        return ReactCurrentBatchConfig.transition
    end,
}