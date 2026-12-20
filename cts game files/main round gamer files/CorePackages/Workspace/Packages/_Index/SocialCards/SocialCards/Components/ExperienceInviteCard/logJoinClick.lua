-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.ExperienceInviteCard.logJoinClick
-- Decompile time: 1.54 ms

local Parent = script:FindFirstAncestor("SocialCards").Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local getPlatformTarget = require(Parent.Analytics).getPlatformTarget
local TelemetryService = game:GetService("TelemetryService")
local u18 = {
    eventName = "clickBtnFromInviteCardInChat",
    throttlingPercentage = 10000,
    description = "Join pressed on a chat experience invite card (ctx touch)",
    links = "https://roblox.atlassian.net/browse/ROACTCHAT-3040",
}
u18.backends = {LoggingProtocol.TelemetryBackends.EventIngest}
u18.lastUpdated = {2026, 11, 20}

local function getClickArgs(a1) -- Line: 25; upvalues: getPlatformTarget (val); types: a1: table
    return {
        eventContext = "touch",
        standardizedFields = {
            Enum.TelemetryStandardizedField.AddSessionInfo,
            Enum.TelemetryStandardizedField.AddOsInfo,
        },
        customFields = {conversationId = a1.conversationId, placeId = a1.placeId},
        legacyOverrideTargetForEventIngest = getPlatformTarget(),
    }
end

return {
    CLICK_CONFIG = u18,
    getClickArgs = getClickArgs,
    logJoinClick = function(a1) -- Line: 40; upvalues: TelemetryService (val), u18 (val), getClickArgs (val); types: a1: table
        TelemetryService:LogEvent(u18, (getClickArgs(a1)))
    end,
}