-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.useLocalizedFileSize
-- Decompile time: 0.81 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local formatFileSize = require(BuildExperience.utils.formatFileSize)

return function(a1) -- Line: 9; upvalues: useLocalization (val), formatFileSize (val); types: a1: number
    return useLocalization({size = formatFileSize(a1)}).size
end