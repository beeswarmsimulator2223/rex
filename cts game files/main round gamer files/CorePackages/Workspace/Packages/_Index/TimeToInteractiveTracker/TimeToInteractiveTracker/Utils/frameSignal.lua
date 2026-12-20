-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Utils.frameSignal
-- Decompile time: 0.54 ms

local RunService = game:GetService("RunService")
return {
    once = function(a1) -- Line: 6; upvalues: RunService (val); types: a1: function
        return RunService.PreRender:Once(a1)
    end,
}