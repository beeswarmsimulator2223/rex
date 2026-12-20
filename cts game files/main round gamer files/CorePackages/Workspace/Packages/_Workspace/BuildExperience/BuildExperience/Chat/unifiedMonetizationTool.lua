-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.unifiedMonetizationTool
-- Decompile time: 3.48 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local SharedFlags = require(Parent.SharedFlags)
local FFlagBuildExperienceManageDevProduct_2 = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local v1 = SharedFlags.FFlagBuildExperienceManageMonetizationTool and FFlagBuildExperienceManageDevProduct_2
local v2 = {}
local v3 = {}
local v4 = nil

if v1 then
    local StudioManageMonetizationTool = CreatorAgentChat.StudioManageMonetizationTool
    local v5 = {
        developerProduct = true,
        gamePass = SharedFlags.FFlagBuildExperienceManageGamePass,
        subscription = SharedFlags.FFlagBuildExperienceManageSubscription,
    }

    for i, j in StudioManageMonetizationTool.KINDS do
        if v5[j] then
            table.insert(v2, j)

            v3[j] = (StudioManageMonetizationTool.forKind(j, v5))
        end
    end

    v4 = StudioManageMonetizationTool.createLocalToolDefinition(v2)
end

return {isEnabled = v1, toolsByKind = v3, localToolDefinition = v4}