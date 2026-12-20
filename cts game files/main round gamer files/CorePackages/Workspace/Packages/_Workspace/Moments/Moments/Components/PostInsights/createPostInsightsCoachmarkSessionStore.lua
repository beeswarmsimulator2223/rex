-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostInsights.createPostInsightsCoachmarkSessionStore
-- Decompile time: 0.87 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 19; upvalues: Signals (val)
    local v1, u4 = Signals.createSignal(false)
    return {
        getIsHandled = v1,
        markHandled = function() -- Line: 24; upvalues: u4 (val)
            u4(true)
        end,
        reset = function() -- Line: 27; upvalues: u4 (val)
            u4(false)
        end,
    }
end