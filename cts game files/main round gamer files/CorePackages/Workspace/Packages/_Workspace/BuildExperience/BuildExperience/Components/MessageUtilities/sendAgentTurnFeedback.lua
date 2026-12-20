-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MessageUtilities.sendAgentTurnFeedback
-- Decompile time: 2.06 ms

local TelemetryService = game:GetService("TelemetryService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)

require(BuildExperience.Chat.chatTypes)
require(script.Parent.FeedbackAction)

local debug = CreatorAgentChat.debug
local u25 = {
    eventName = "agentTurnFeedback",
    description = "Fires when a user interacts with an agent turn (thumbs up, thumbs down, copy, or revert).",
    backends = {"Points", "EventIngest"},
}
u25.throttlingPercentage = game:DefineFastInt("AgentTurnFeedbackEventThrottleHundredthsPercent", 0)
u25.lastUpdated = {2026, 7, 30}

return function(a1, a2) -- Line: 24; upvalues: debug (val), TelemetryService (val), u25 (val)
    local v1 = {
        action = a1,
        universeid = a2.universeId,
        placeid = a2.placeId,
        sessionid = a2.sessionId,
        sequenceId = a2.sequenceId,
        turnId = a2.turnId,
    }
    debug.log(
        "info",
        "agent_turn_feedback sending event",
        {customFields = v1}
    )

    TelemetryService:LogEvent(
        u25,
        {customFields = v1}
    )
end