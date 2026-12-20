-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.stepListToolLabels
-- Decompile time: 0.81 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local u8 = {
    execute_luau = "Feature.Build.Label.ToolCodeRunning",
    manage_developer_product = "Feature.Build.Label.ToolDeveloperProductRunning",
    manage_game_pass = "Feature.Build.Label.ToolGamePassRunning",
    manage_subscription = "Feature.Build.Label.ToolSubscriptionRunning",
    manage_monetization = "Feature.Build.Label.ToolMonetizationRunning",
}

return {
    getRunningKey = function(a1) -- Line: 17; upvalues: LocalizationStrings (val), u8 (val); types: a1: string?
        local v1 = LocalizationStrings.getChatToolActivityLocalizationKey(a1, "in_progress")

        if v1 ~= nil and a1 ~= nil then
            return u8[a1] or v1
        end

        return v1
    end,
}