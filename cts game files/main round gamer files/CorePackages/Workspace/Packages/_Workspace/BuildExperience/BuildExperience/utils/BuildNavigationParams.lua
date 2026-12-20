-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.BuildNavigationParams
-- Decompile time: 1.15 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(Parent.DataHydration.CreatorAgentChat)
require(BuildExperience.Chat.chatTypes)
require(BuildExperience.Telemetry.getCreatorCreditUsageImpressionParameters)

return {
    BUILD_HOME_SCREEN = "BuildHome",
    BUILD_CHAT_SCREEN = "BuildChat",
    getTarget = function(a1) -- Line: 26
        return (a1.getParam("target"))
    end,
    getSubagentTaskState = function(a1) -- Line: 30
        return (a1.getParam("subagentTaskState"))
    end,
    getSubagentTaskGroupName = function(a1) -- Line: 34
        return (a1.getParam("subagentTaskGroupName"))
    end,
    getInitialPrompt = function(a1) -- Line: 40
        return (a1.getParam("initialPrompt"))
    end,
    getShouldDismissOnBack = function(a1) -- Line: 47
        return a1.getParam("dismissOnBack") == true
    end,
    getUsageEntryContext = function(a1) -- Line: 52; types: a1: table
        return (a1.getParam("entryContext"))
    end,
}