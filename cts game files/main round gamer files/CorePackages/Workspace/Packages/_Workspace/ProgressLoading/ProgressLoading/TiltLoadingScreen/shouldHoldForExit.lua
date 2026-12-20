-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.TiltLoadingScreen.shouldHoldForExit
-- Decompile time: 0.67 ms

local Parent = (script:FindFirstAncestor("ProgressLoading")).Parent
local FFlagTiltLoadingScreenEnterExitHold = require(Parent.SharedFlags).FFlagTiltLoadingScreenEnterExitHold

return function(a1) -- Line: 6; upvalues: FFlagTiltLoadingScreenEnterExitHold (val); types: a1: boolean
    return FFlagTiltLoadingScreenEnterExitHold and not a1
end