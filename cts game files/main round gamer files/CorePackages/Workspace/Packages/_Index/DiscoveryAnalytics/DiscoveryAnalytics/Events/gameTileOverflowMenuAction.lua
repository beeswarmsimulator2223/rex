-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.gameTileOverflowMenuAction
-- Decompile time: 2.19 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local u23 = game:DefineFastInt("GameTileOverflowMenuActionThrottleHundrethsPercent", 0)
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppEnableNxMRoduxApportioning = SharedFlags.FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppGameTileDirectActionTelemetry = SharedFlags.FFlagLuaAppGameTileDirectActionTelemetry
local FFlagSduiGameTileDirectAction = SharedFlags.FFlagSduiGameTileDirectAction
local strictInterface = t.strictInterface
local v1 = {
    universeId = t.string,
    sortId = t.optional(t.string),
    actionType = t.string,
    menuItem = t.optional(t.string),
    availableMenuItems = t.optional(t.string),
}
v1.contentType = if not FFlagLuaAppEnableNxMRoduxApportioning then nil else t.optional(t.string)
v1.isDirectAction = if FFlagLuaAppGameTileDirectActionTelemetry then
    t.optional(t.boolean)
else
    if not FFlagSduiGameTileDirectAction then nil else t.optional(t.boolean)
local u63 = strictInterface(v1)

return function(a1, a2)
    -- Line: 28
    -- upvalues: DiscoveryEventErrorLogger (val), u63 (val), u23 (val), TelemetryService (val)
    -- types: a2: string
    if not a2 then
        DiscoveryEventErrorLogger.reportError("GameTileOverflowMenuActionInvalidInterface", "event is missing context")
    end

    local v1, v2 = u63(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("GameTileOverflowMenuActionInvalidInterface", v2)
    end

    TelemetryService:LogEvent(
        {
            eventName = "gameTileOverflowMenuAction",
            description = "User has taken an action with the Game Tile Overflow Menu",
            backends = {"EventIngest"},
            throttlingPercentage = u23,
            lastUpdated = {26, 9, 23},
        },
        {
            eventContext = a2,
            standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
            customFields = a1,
        }
    )
end