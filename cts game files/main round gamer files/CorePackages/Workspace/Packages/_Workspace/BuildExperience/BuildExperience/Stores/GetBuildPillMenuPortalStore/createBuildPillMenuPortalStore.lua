-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetBuildPillMenuPortalStore.createBuildPillMenuPortalStore
-- Decompile time: 0.86 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 11; upvalues: Signals (val)
    local v1, v2 = Signals.createSignal(nil)
    return {getPortalTarget = v1, setPortalTarget = v2}
end