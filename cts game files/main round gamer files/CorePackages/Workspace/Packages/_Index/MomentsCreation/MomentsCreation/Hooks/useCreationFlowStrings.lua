-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Hooks.useCreationFlowStrings
-- Decompile time: 0.65 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local creationFlowStrings = require(MomentsCreation.creationFlowStrings)

return function() -- Line: 10; upvalues: useLocalization (val), creationFlowStrings (val)
    return useLocalization(creationFlowStrings)
end