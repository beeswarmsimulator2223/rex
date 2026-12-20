-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Network.createPaymentSession
-- Decompile time: 4.26 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local Promise = require(Parent.Promise)
local Url = (require(Parent.Http)).Url
local SurfaceContext = require(RobloxSubscriptionPurchaseApp.Enums.SurfaceContext)
local SurfaceName = require(RobloxSubscriptionPurchaseApp.Enums.SurfaceName)

require(RobloxSubscriptionPurchaseApp.types)
require(script.Parent.CreatePaymentSessionTypes)

local HttpRequest = require(script.Parent.HttpRequest)
local logRobloxSubscriptionUpsellCounter = require(RobloxSubscriptionPurchaseApp.Utils.logRobloxSubscriptionUpsellCounter)
local logRobloxSubscriptionUpsellTelemetryEvent = require(RobloxSubscriptionPurchaseApp.Utils.logRobloxSubscriptionUpsellTelemetryEvent)
local RobloxSubscriptionUpsellTelemetry = require(RobloxSubscriptionPurchaseApp.Events.RobloxSubscriptionUpsellTelemetry)
local FFlagSubscriptionUpsellCounterWithErrorReason = require(RobloxSubscriptionPurchaseApp.Flags.FFlagSubscriptionUpsellCounterWithErrorReason)
local FFlagRobloxPlusSheetLayoutOptions = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusSheetLayoutOptions)
local HttpService = game:GetService("HttpService")
local u61 = Url.APIS_URL .. "payments-gateway/v1/payment-sessions"

return function(a1)
    -- Line: 26
    -- upvalues: SurfaceContext (val), SurfaceName (val), FFlagRobloxPlusSheetLayoutOptions (val), HttpRequest (val)
    -- upvalues: u61 (val), logRobloxSubscriptionUpsellCounter (val), RobloxSubscriptionUpsellTelemetry (val)
    -- upvalues: FFlagSubscriptionUpsellCounterWithErrorReason (val), logRobloxSubscriptionUpsellTelemetryEvent (val)
    -- upvalues: HttpService (val), Promise (val)
    local v1 = a1

    if not v1 then
        v1 = {context = SurfaceContext.Unspecified, surfaceName = SurfaceName.Unspecified}
        v1.metadata = {}
    end

    local v2 = {}
    local Unspecified = if not FFlagRobloxPlusSheetLayoutOptions then
        v1.surfaceName
    else
        if v1.surfaceName ~= SurfaceName.InterstitialAd then
            v1.surfaceName
        else
            SurfaceName.Unspecified
    v2.entryPoint = Unspecified
    local universeId = v1.metadata.universeId

    if universeId ~= nil then
        v2.universeId = universeId
    end

    return ((HttpRequest.new():post(u61, v2)):andThen(function(a1) -- Line: 50
        local paymentSession = a1.paymentSession
        local id = paymentSession and paymentSession.id

        if type(id) == "string" then
            return id
        end

        return ""
    end)):catch(function(a1)
        -- Line: 56
        -- upvalues: logRobloxSubscriptionUpsellCounter (upval), RobloxSubscriptionUpsellTelemetry (upval)
        -- upvalues: FFlagSubscriptionUpsellCounterWithErrorReason (upval)
        -- upvalues: logRobloxSubscriptionUpsellTelemetryEvent (upval), HttpService (upval), Promise (upval)
        logRobloxSubscriptionUpsellCounter(RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionCreatePaymentSessionFailedCounter)

        if FFlagSubscriptionUpsellCounterWithErrorReason then
            local v1 = logRobloxSubscriptionUpsellTelemetryEvent
            local RobloxSubscriptionCreatePaymentSessionFailedEvent = RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionCreatePaymentSessionFailedEvent
            local v2 = {}
            local v3 = if type(a1) ~= "table" then tostring(a1) else HttpService:JSONEncode(a1)
            v2.errorReason = v3

            v1(RobloxSubscriptionCreatePaymentSessionFailedEvent, v2)
        end

        return Promise.resolve("")
    end)
end