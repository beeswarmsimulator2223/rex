-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Utils.buildSubscriptionPurchaseFlowPayload
-- Decompile time: 9.94 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local HttpService = game:GetService("HttpService")
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local FFlagEnablePlusReferralTelemetry = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnablePlusReferralTelemetry)
local Parent = RobloxSubscriptionPurchaseApp.Parent
local FFlagEnablePlusReferralEntrypointTelemetry = require(Parent.SharedFlags).FFlagEnablePlusReferralEntrypointTelemetry
local isRobloxSubscriptionProductFreeTrial = require(RobloxSubscriptionPurchaseApp.Utils.isRobloxSubscriptionProductFreeTrial)

require(RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel)

local RobloxPlusSheetKind = require(RobloxSubscriptionPurchaseApp.Enums.RobloxPlusSheetKind)
local FFlagTTOnboardingSheet = require(RobloxSubscriptionPurchaseApp.Flags.FFlagTTOnboardingSheet)
local FFlagPlusMembershipConfigChangeCheck = (require(Parent.SharedFlags)).FFlagPlusMembershipConfigChangeCheck

return function(a1)
    -- Line: 22
    -- upvalues: RobloxSubscriptionStore (val), FFlagTTOnboardingSheet (val), isRobloxSubscriptionProductFreeTrial (val)
    -- upvalues: FFlagEnablePlusReferralTelemetry (val), FFlagEnablePlusReferralEntrypointTelemetry (val)
    -- upvalues: RobloxPlusSheetKind (val), HttpService (val), FFlagPlusMembershipConfigChangeCheck (val)
    -- types: a1: string
    local v1
    local v2 = RobloxSubscriptionStore.get()
    local v3 = v2.getEntryContext()
    local v4 = v2.getRobloxSubscriptionProduct()
    local v5 = v2.getPaymentSessionId()
    local v6 = if not FFlagTTOnboardingSheet then nil else v2.getPurchaseUIOptions()
    local v7 = ""
    local v8 = ""

    if v4 and v4.ProductKey then
        v7 = v4.ProductKey.Id or ""
        v8 = v4.ProductKey.Type or ""
    end

    local v9 = ""

    if v4 then
        v9 = v4.LocalizedPriceDisplayString or ""
    end

    local metadata = v3.metadata or {}
    local universeId = metadata.universeId

    if universeId == nil then
        local GameId = game.GameId

        if GameId > 0 then
            universeId = GameId
        end
    end

    local surfaceName = v3.surfaceName
    local context = v3.context
    local clientSessionId = v3.clientSessionId
    local clientSessionIdType = if not clientSessionId then nil else clientSessionId.clientSessionIdType
    local clientSessionId_2 = if not clientSessionId then "" else clientSessionId.clientSessionId
    local v10 = {event_name = a1}
    v10.client_session_id_type = if clientSessionIdType == nil then "" else clientSessionIdType
    v10.client_session_id = clientSessionId_2
    v10.purchase_flow_uuid = clientSessionId_2
    v10.product_id = v7
    v10.product_type = v8
    v10.surface_name = if surfaceName == nil then "" else tostring(surfaceName)
    v10.surface_context = if context == nil then "" else tostring(context)
    v10.trial_status = isRobloxSubscriptionProductFreeTrial(v4)
    v10.display_price = v9
    v10.ingest_timestamp_milliseconds = DateTime.now().UnixTimestampMillis

    if v5 ~= "" then
        v10.payment_session_id = v5
    end

    if universeId ~= nil then
        v10.universe_id = universeId
    end

    if FFlagEnablePlusReferralTelemetry then
        v1 = v2.getReferrerId()

        if v1 and v1 > 0 then
            v10.referrer_id = tostring(v1)
        end
    end

    if FFlagEnablePlusReferralEntrypointTelemetry and v3.entrypoint then
        v10.entrypoint = v3.entrypoint
    end

    if FFlagTTOnboardingSheet and v6 and v6.sheetKind == RobloxPlusSheetKind.TT then
        v10.event_metadata = HttpService:JSONEncode({sheet_kind = v6.sheetKind})
    end

    if FFlagPlusMembershipConfigChangeCheck and v2.getPurchaseFlowOptions().includeUpgrades == true then
        v1 = if not v10.event_metadata then {} else HttpService:JSONDecode(v10.event_metadata)
        v1.include_upgrades = true
        v10.event_metadata = HttpService:JSONEncode(v1)
    end

    return v10
end