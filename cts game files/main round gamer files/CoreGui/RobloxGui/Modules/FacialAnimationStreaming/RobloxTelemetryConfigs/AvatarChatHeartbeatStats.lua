-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FacialAnimationStreaming.RobloxTelemetryConfigs.AvatarChatHeartbeatStats
-- Decompile time: 0.52 ms

local CorePackages = game:GetService("CorePackages")
local LoggingProtocol = require(CorePackages.Workspace.Packages.LoggingProtocol)

game:DefineFastInt("AvatarChatHeartbeatStatsEventThrottleHundrethsPercent", 0)

return {
    eventName = "avatarChatHeartbeatStats",
    description = "Report Avatar Chat session heartbeat to EventIngest.",
    links = "https://roblox.atlassian.net/wiki/spaces/DA/pages/2025358355/Logging+Specs+Avatar+Chat+Heartbeat+Stats",
    backends = {LoggingProtocol.TelemetryBackends.Points},
    throttlingPercentage = game:GetFastInt("AvatarChatHeartbeatStatsEventThrottleHundrethsPercent"),
    lastUpdated = {23, 3, 15},
}