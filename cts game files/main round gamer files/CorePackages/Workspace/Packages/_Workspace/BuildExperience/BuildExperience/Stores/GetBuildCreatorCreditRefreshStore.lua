-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetBuildCreatorCreditRefreshStore
-- Decompile time: 0.64 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Signals = require(BuildExperience.Parent.Signals)
local createBuildCreatorCreditRefreshStore = require(script.createBuildCreatorCreditRefreshStore)

return Signals.createComputed(function() -- Line: 5; upvalues: createBuildCreatorCreditRefreshStore (val)
    return createBuildCreatorCreditRefreshStore()
end)