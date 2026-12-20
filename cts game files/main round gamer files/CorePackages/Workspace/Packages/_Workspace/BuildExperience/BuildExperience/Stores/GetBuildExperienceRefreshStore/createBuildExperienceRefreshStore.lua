-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetBuildExperienceRefreshStore.createBuildExperienceRefreshStore
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 11; upvalues: Signals (val)
    local v1, u4 = Signals.createSignal(0)
    return {
        getRefreshTick = v1,
        bumpRefreshTick = function() -- Line: 14; upvalues: u4 (val)
            u4(function(a1) -- Line: 15; types: a1: number
                return a1 + 1
            end)
        end,
    }
end