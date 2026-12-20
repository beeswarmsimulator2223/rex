-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler.ReactFiberWorkInProgress
-- Decompile time: 0.52 ms

local ReactFiberLane = require(script.Parent.ReactFiberLane)
local NoLanes = ReactFiberLane.NoLanes
local mergeLanes = ReactFiberLane.mergeLanes

return {
    workInProgressRootSkippedLanes = function(a1) -- Line: 24; upvalues: NoLanes (ref)
        if a1 == nil then
            return NoLanes
        end

        return a1
    end,
    markSkippedUpdateLanes = function(a1) -- Line: 34; upvalues: NoLanes (ref), mergeLanes (val)
        NoLanes = mergeLanes(a1, NoLanes)
    end,
}