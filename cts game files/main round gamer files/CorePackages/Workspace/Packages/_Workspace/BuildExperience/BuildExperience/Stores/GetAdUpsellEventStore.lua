-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetAdUpsellEventStore
-- Decompile time: 0.46 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local Signals = require(Parent.Signals)
local createAdUpsellEventStore = require(script.createAdUpsellEventStore)

return Signals.createComputed(function() -- Line: 9; upvalues: createAdUpsellEventStore (val)
    return createAdUpsellEventStore()
end)