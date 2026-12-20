-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorEligibility.getCreatorEligibilityStore
-- Decompile time: 0.79 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createCreatorEligibilityStore = require(script.Parent.createCreatorEligibilityStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createCreatorEligibilityStore (val)
    return createCreatorEligibilityStore()
end)