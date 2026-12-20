-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.TelemetryHandlers.SduiGameTileOverflowMenuTelemetryHandler
-- Decompile time: 3.61 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local OmniRecommendationsContentType = require(Parent.DiscoveryTypes).OmniRecommendationsContentType
local FFlagSduiGameTileDirectAction = require(Parent.SharedFlags).FFlagSduiGameTileDirectAction
local FFlagLuaAppEnableFlexibleFeatureTileVariants = (require(Parent.SharedFlags)).FFlagLuaAppEnableFlexibleFeatureTileVariants
local findAnalyticsFieldInAncestors = SduiCoreSystem.findAnalyticsFieldInAncestors
local gameTileOverflowMenuAction = DiscoveryAnalytics.Events.gameTileOverflowMenuAction
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue

return function(a1, a2, a3)
    -- Line: 19
    -- upvalues: getActionTelemetryFieldValue (val), FFlagLuaAppEnableFlexibleFeatureTileVariants (val)
    -- upvalues: FFlagSduiGameTileDirectAction (val), findAnalyticsFieldInAncestors (val)
    -- upvalues: gameTileOverflowMenuAction (val), OmniRecommendationsContentType (val)
    local v1 = getActionTelemetryFieldValue(a1, a2, "menuItemId")

    if typeof(v1) == "string" and v1 ~= "" then
        local v2 = getActionTelemetryFieldValue(a1, a2, "universeId")
        local v3 = getActionTelemetryFieldValue(a1, a2, "collectionId")
        local v4 = if not FFlagLuaAppEnableFlexibleFeatureTileVariants then
            nil
        else
            getActionTelemetryFieldValue(a1, a2, "contentType")
        local v5 = getActionTelemetryFieldValue(a1, a2, "availableMenuItemIds", v1)
        local v6 = if not FFlagSduiGameTileDirectAction then
            nil
        else
            findAnalyticsFieldInAncestors("isDirectAction", a2)
        local v7 = a3.appPage or "Unknown"
        local v8 = {
            actionType = "GameTileOverflowMenuItemActivated",
            universeId = if not FFlagLuaAppEnableFlexibleFeatureTileVariants then
                v2
            else
                if v4 ~= OmniRecommendationsContentType.AdLink then v2 else v2 or "",
            sortId = v3,
            menuItem = v1,
        }
        v8.availableMenuItems = if typeof(v5) ~= "string" then nil else v5
        v8.isDirectAction = if typeof(v6) ~= "boolean" then nil else v6
        v8.contentType = if not FFlagLuaAppEnableFlexibleFeatureTileVariants then
            nil
        else
            if typeof(v4) ~= "string" then nil else v4

        gameTileOverflowMenuAction(v8, v7)
    end
end