-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.formatFileSize
-- Decompile time: 1.21 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local NumberLocalization = require(Parent.Localization).NumberLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)

return function(a1) -- Line: 16; upvalues: LocalizationStrings (val), NumberLocalization (val); types: a1: number
    local v1
    return {
        if not v1 then LocalizationStrings.FILE_SIZE_KB else LocalizationStrings.FILE_SIZE_MB,
        number = NumberLocalization.localizeDecimal(a1 / (if not (a1 >= 1048576) then 1024 else 1048576), game:GetService("LocalizationService").RobloxLocaleId, 1),
    }
end