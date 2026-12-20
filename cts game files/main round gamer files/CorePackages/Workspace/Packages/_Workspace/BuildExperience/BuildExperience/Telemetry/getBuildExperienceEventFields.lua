-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.getBuildExperienceEventFields
-- Decompile time: 1.20 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local chatOpenTelemetry = require(Parent.DataHydration.CreatorAgentChat).chatOpenTelemetry

return function(a1, a2, a3)
    -- Line: 19
    -- upvalues: chatOpenTelemetry (val), HttpService (val)
    -- types: a1: string, a2: table, a3: table?
    local v1, v2 = chatOpenTelemetry.resolveEventIds(a2.chatOpenId, a2.conversationId, a2.universeId)
    return {
        eventType = a1,
        universeId = a2.universeId,
        placeId = a2.placeId,
        conversationId = a2.conversationId or v2,
        messageId = a2.messageId,
        turnId = a2.turnId,
        chatOpenId = v1,
        parameters = if not a3 then nil else HttpService:JSONEncode(a3),
    }
end