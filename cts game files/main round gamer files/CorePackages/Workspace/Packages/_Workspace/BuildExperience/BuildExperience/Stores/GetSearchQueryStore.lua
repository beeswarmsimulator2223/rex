-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetSearchQueryStore
-- Decompile time: 1.00 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local Signals = require(Parent.Signals)
local createSearchQueryStore = require(script.createSearchQueryStore)

return Signals.createComputed(function() -- Line: 7; upvalues: createSearchQueryStore (val)
    return createSearchQueryStore()
end)