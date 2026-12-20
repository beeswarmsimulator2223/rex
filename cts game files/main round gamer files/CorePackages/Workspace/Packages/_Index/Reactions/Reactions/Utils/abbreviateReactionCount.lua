-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Reactions.Reactions.Utils.abbreviateReactionCount
-- Decompile time: 0.83 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = (script:FindFirstAncestor("Reactions")).Parent
local Localization = require(Parent.Localization)

return function(a1) -- Line: 8; upvalues: Localization (val), LocalizationService (val); types: a1: number
    return Localization.abbreviateCount(a1, LocalizationService.RobloxLocaleId)
end