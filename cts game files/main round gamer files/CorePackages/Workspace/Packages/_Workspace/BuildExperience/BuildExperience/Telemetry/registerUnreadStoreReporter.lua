-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.registerUnreadStoreReporter
-- Decompile time: 0.67 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local unreadDotTelemetry = require(script.Parent.unreadDotTelemetry)
local u15 = {
    ack = unreadDotTelemetry.reportUnreadAck,
    refresh = unreadDotTelemetry.reportUnreadRefresh,
}

return function() -- Line: 14; upvalues: CreatorAgentChat (val), u15 (val)
    CreatorAgentChat.setUnreadStoreReporter(u15)
end