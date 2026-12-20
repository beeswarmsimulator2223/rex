-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetBuildUserHistoryStore
-- Decompile time: 0.78 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local Signals = require(Parent.Signals)
local createBuildUserHistoryStore = require(script.createBuildUserHistoryStore)

return Signals.createComputed(function() -- Line: 10; upvalues: createBuildUserHistoryStore (val)
    return createBuildUserHistoryStore()
end)