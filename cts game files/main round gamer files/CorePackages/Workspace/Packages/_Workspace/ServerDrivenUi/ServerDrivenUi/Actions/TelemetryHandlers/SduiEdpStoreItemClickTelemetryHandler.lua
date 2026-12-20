-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.TelemetryHandlers.SduiEdpStoreItemClickTelemetryHandler
-- Decompile time: 1.35 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local EdpStoreAnalytics = require(Parent.EdpStoreAnalytics)
local EdpStoreAnalyticsLogger = EdpStoreAnalytics.EdpStoreAnalyticsLogger
local StoreEnums = EdpStoreAnalytics.Constants.StoreEnums
local getActionTelemetryFieldValue = require(Parent.SduiCoreSystem).getActionTelemetryFieldValue

return function(a1, a2, a3)
    -- Line: 16
    -- upvalues: getActionTelemetryFieldValue (val), EdpStoreAnalyticsLogger (val), StoreEnums (val)
    local v1 = getActionTelemetryFieldValue(a1, a2, "productType")

    if v1 == nil then
        return
    end

    local v2 = getActionTelemetryFieldValue(a1, a2, "edpLocationType")
    local v3 = getActionTelemetryFieldValue(a1, a2, "universeId")
    local v4 = getActionTelemetryFieldValue(a1, a2, "productId")

    EdpStoreAnalyticsLogger.logEvent(StoreEnums.ActionType.ItemClick, v1, v2, tonumber(v3), tonumber(v4), (tostring(v4)))
end