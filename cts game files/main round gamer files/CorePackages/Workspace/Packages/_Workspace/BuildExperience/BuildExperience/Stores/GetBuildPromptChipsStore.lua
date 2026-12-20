-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetBuildPromptChipsStore
-- Decompile time: 0.41 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local Signals = require(Parent.Signals)
local createBuildPromptChipsStore = require(script.createBuildPromptChipsStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createBuildPromptChipsStore (val)
    return createBuildPromptChipsStore()
end)