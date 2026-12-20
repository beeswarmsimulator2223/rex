-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ProfileInsights.ProfileInsightsStore
-- Decompile time: 1.08 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createProfileInsightsStore = require(script.Parent.createProfileInsightsStore)
local u16 = Signals.createComputed(function() -- Line: 8; upvalues: createProfileInsightsStore (val)
    return createProfileInsightsStore()
end)

return {
    get = function() -- Line: 13; upvalues: u16 (val)
        return u16(false)
    end,
}