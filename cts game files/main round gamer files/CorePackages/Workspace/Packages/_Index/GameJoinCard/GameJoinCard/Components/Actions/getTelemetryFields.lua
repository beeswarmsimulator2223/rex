-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.Actions.getTelemetryFields
-- Decompile time: 0.80 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
require(script.Parent.Types)
require(GameJoinCard.Analytics.useGameJoinCardAnalytics)

return function(a1) -- Line: 6
    local telemetry = a1.telemetry
    local universeId = telemetry.universeId
    local v1 = {friendId = a1.userId}
    v1.universeId = if universeId == nil then nil else if universeId == "" then nil else universeId
    v1.absolutePosition = telemetry.absolutePosition
    v1.joinGameCardId = telemetry.joinGameCardId

    return v1
end