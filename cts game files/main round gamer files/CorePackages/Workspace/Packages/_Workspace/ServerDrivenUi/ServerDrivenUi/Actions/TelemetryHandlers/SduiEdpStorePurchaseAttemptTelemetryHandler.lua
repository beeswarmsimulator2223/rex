-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.TelemetryHandlers.SduiEdpStorePurchaseAttemptTelemetryHandler
-- Decompile time: 4.03 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local EdpStoreAnalytics = require(Parent.EdpStoreAnalytics)
local EdpStoreAnalyticsLogger = EdpStoreAnalytics.EdpStoreAnalyticsLogger
local StoreEnums = EdpStoreAnalytics.Constants.StoreEnums
local ProductKind = require(Parent.PurchasePromptLite).Enums.ProductKind
local getActionTelemetryFieldValue = (require(Parent.SduiCoreSystem)).getActionTelemetryFieldValue
local u21 = {}
u21[ProductKind.Gamepass] = StoreEnums.ProductType.GamePasses
u21[ProductKind.DeveloperSubscription] = StoreEnums.ProductType.Subscriptions
u21[ProductKind.Product] = StoreEnums.ProductType.DeveloperProducts

return function(a1, a2, a3)
    -- Line: 25
    -- upvalues: getActionTelemetryFieldValue (val), u21 (val), EdpStoreAnalyticsLogger (val), StoreEnums (val)
    local v1 = getActionTelemetryFieldValue(a1, a2, "kind")
    local v2 = v1 and u21[v1]

    if v2 == nil then
        return
    end

    local v3 = getActionTelemetryFieldValue(a1, a2, "edpLocationType")
    local v4 = getActionTelemetryFieldValue(a1, a2, "universeId")
    local v5 = getActionTelemetryFieldValue(a1, a2, "productId")

    EdpStoreAnalyticsLogger.logEvent(StoreEnums.ActionType.PurchaseAttemptClick, v2, v3, tonumber(v4), tonumber(v5), (tostring(v5)))
end