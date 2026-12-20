-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.BuyRobuxRouting.BuyRobuxRouting.Destination
-- Decompile time: 5.83 ms

local BuyRobuxRouting = script:FindFirstAncestor("BuyRobuxRouting")
local Parent = BuyRobuxRouting.Parent
local ContentProvider = game:GetService("ContentProvider")
local HttpService = game:GetService("HttpService")
local SharedFlags = require(Parent.SharedFlags)
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local getAppFeaturePolicies = require(Parent.UniversalAppPolicy).getAppFeaturePolicies
local isSduiBuyRobuxSupported = require(BuyRobuxRouting.isSduiBuyRobuxSupported)
local FFlagBuyRobuxRoutingAppendWebContext = require(BuyRobuxRouting.Flags.FFlagBuyRobuxRoutingAppendWebContext)
local FFlagBuyRobuxRoutingAppendLayerName = require(BuyRobuxRouting.Flags.FFlagBuyRobuxRoutingAppendLayerName)
local FFlagEnableBuyRobuxNextJS = SharedFlags.FFlagEnableBuyRobuxNextJS
local FFlagBuyRobuxLatencyIxpEnabled = SharedFlags.FFlagBuyRobuxLatencyIxpEnabled
local FFlagEnableBuyRobuxSdui = SharedFlags.FFlagEnableBuyRobuxSdui
local FStringPaymentsBuyRobuxLayer = SharedFlags.FStringPaymentsBuyRobuxLayer
local FFlagBypassBuyRobuxSduiSupportForWebRouting = SharedFlags.FFlagBypassBuyRobuxSduiSupportForWebRouting
local logBuyRobuxRoutingDecision = require(script.Parent.logBuyRobuxRoutingDecision)
local u55 = string.gsub(ContentProvider.BaseUrl:lower(), "/m.", "/www.")

local function isExcludedRegion() -- Line: 47; upvalues: getAppFeaturePolicies (val)
    local v1 = getAppFeaturePolicies()
    return v1.useLuobuAuthentication()
        or v1.getUseVNGUserAgreementPopup()
            or v1.getRedirectBuyRobuxToVNG() or v1.getShowVNGTosForRobuxUpsell()
end

local function buildUrl(a1, a2) -- Line: 55; upvalues: HttpService (val), u55 (val); types: a1: string, a2: table
    local v1 = {}

    if a2.analyticId ~= nil then
        table.insert(v1, "analyticId=" .. (HttpService:UrlEncode(a2.analyticId)))
    end

    if a2.productId ~= nil then
        table.insert(v1, "product_id=" .. (HttpService:UrlEncode(a2.productId)))
    end

    return u55 .. a1 .. (if not (#v1 > 0) then "" else "?" .. table.concat(v1, "&"))
end

local function appendRoutingContext(a1, a2)
    -- Line: 70
    -- upvalues: HttpService (val), FFlagBuyRobuxRoutingAppendLayerName (val), FStringPaymentsBuyRobuxLayer (val)
    -- types: a1: string, a2: string?
    local v1 = {}

    if a2 ~= nil then
        table.insert(v1, "variant=" .. (HttpService:UrlEncode(a2)))

        if FFlagBuyRobuxRoutingAppendLayerName and FStringPaymentsBuyRobuxLayer ~= "" then
            table.insert(v1, "layerName=" .. (HttpService:UrlEncode(FStringPaymentsBuyRobuxLayer)))
        end
    end

    table.insert(v1, "startMs=" .. (tostring((DateTime.now()).UnixTimestampMillis)))

    return a1
        .. (if not string.find(a1, "?", 1, true) then "?" else "&") .. table.concat(v1, "&")
end

local function webDestination(a1, a2) -- Line: 83; types: a1: string, a2: boolean
    return {kind = "web", url = a1, shouldExpose = a2}
end

local function resolveDestination(a1)
    -- Line: 131
    -- upvalues: buildUrl (val), getAppFeaturePolicies (val), logBuyRobuxRoutingDecision (val)
    -- upvalues: FFlagBypassBuyRobuxSduiSupportForWebRouting (val), isSduiBuyRobuxSupported (val)
    -- upvalues: FFlagEnableBuyRobuxSdui (val), FFlagBuyRobuxLatencyIxpEnabled (val), FFlagEnableBuyRobuxNextJS (val)
    -- types: a1: table
    local v1 = buildUrl("upgrades/robux", a1)
    local v2 = getAppFeaturePolicies()

    if v2.useLuobuAuthentication()
        or v2.getUseVNGUserAgreementPopup()
        or v2.getRedirectBuyRobuxToVNG()
        or v2.getShowVNGTosForRobuxUpsell() then
        logBuyRobuxRoutingDecision("controlWeb", "excludedRegion")
        return {kind = "web", shouldExpose = false, url = v1}
    end

    if not FFlagBypassBuyRobuxSduiSupportForWebRouting and not isSduiBuyRobuxSupported() then
        logBuyRobuxRoutingDecision("controlWeb", "sduiNotSupported")
        return {kind = "web", shouldExpose = false, url = v1}
    end

    if FFlagEnableBuyRobuxSdui then
        logBuyRobuxRoutingDecision("nativeSdui", "experimentArm")
        return {kind = "native", shouldExpose = FFlagBuyRobuxLatencyIxpEnabled}
    end

    if FFlagEnableBuyRobuxNextJS then
        logBuyRobuxRoutingDecision("nextJsWeb", "experimentArm")
        return {
            kind = "web",
            url = buildUrl("upgrades/robux/v2", a1),
            shouldExpose = FFlagBuyRobuxLatencyIxpEnabled,
        }
    end

    logBuyRobuxRoutingDecision("controlWeb", "experimentArm")

    return {kind = "web", url = v1, shouldExpose = FFlagBuyRobuxLatencyIxpEnabled}
end

local u65 = if not FFlagBuyRobuxRoutingAppendWebContext then
    resolveDestination
else
    function(a1)
        -- Line: 95
        -- upvalues: getAppFeaturePolicies (val), logBuyRobuxRoutingDecision (val), appendRoutingContext (val)
        -- upvalues: buildUrl (val), FFlagBypassBuyRobuxSduiSupportForWebRouting (val), isSduiBuyRobuxSupported (val)
        -- upvalues: FFlagEnableBuyRobuxSdui (val), FFlagBuyRobuxLatencyIxpEnabled (val)
        -- upvalues: FFlagEnableBuyRobuxNextJS (val)
        -- types: a1: table
        local v1 = getAppFeaturePolicies()

        if v1.useLuobuAuthentication()
            or v1.getUseVNGUserAgreementPopup()
            or v1.getRedirectBuyRobuxToVNG()
            or v1.getShowVNGTosForRobuxUpsell() then
            logBuyRobuxRoutingDecision("controlWeb", "excludedRegion")
            return {
                kind = "web",
                shouldExpose = false,
                url = appendRoutingContext(buildUrl("upgrades/robux", a1), nil),
            }
        end

        if not FFlagBypassBuyRobuxSduiSupportForWebRouting and not isSduiBuyRobuxSupported() then
            logBuyRobuxRoutingDecision("controlWeb", "sduiNotSupported")
            return {
                kind = "web",
                shouldExpose = false,
                url = appendRoutingContext(buildUrl("upgrades/robux", a1), nil),
            }
        end

        if FFlagEnableBuyRobuxSdui then
            logBuyRobuxRoutingDecision("nativeSdui", "experimentArm")
            return {kind = "native", shouldExpose = FFlagBuyRobuxLatencyIxpEnabled}
        end

        if FFlagEnableBuyRobuxNextJS then
            logBuyRobuxRoutingDecision("nextJsWeb", "experimentArm")
            return {
                kind = "web",
                url = appendRoutingContext(buildUrl("upgrades/robux/v2", a1), "nextjs"),
                shouldExpose = FFlagBuyRobuxLatencyIxpEnabled,
            }
        end

        logBuyRobuxRoutingDecision("controlWeb", "experimentArm")

        return {
            kind = "web",
            url = appendRoutingContext(buildUrl("upgrades/robux", a1), "control"),
            shouldExpose = FFlagBuyRobuxLatencyIxpEnabled,
        }
    end

return {
    fallbackWebUrl = function(a1) -- Line: 91; upvalues: buildUrl (val); types: a1: table
        return (buildUrl("upgrades/robux", a1))
    end,
    resolveDestination = u65,
    logExposure = function(a1)
        -- Line: 162
        -- upvalues: FStringPaymentsBuyRobuxLayer (val), IXPServiceWrapper (val)
        -- types: a1: table
        if a1.shouldExpose and FStringPaymentsBuyRobuxLayer ~= "" then
            IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringPaymentsBuyRobuxLayer)
        end
    end,
    resolveAndLogDestination = function(a1)
        -- Line: 172
        -- upvalues: FFlagBuyRobuxRoutingAppendWebContext (val), u65 (val), resolveDestination (val)
        -- upvalues: FStringPaymentsBuyRobuxLayer (val), IXPServiceWrapper (val)
        -- types: a1: table
        local v1 = if not FFlagBuyRobuxRoutingAppendWebContext then resolveDestination(a1) else u65(a1)

        if v1.shouldExpose and FStringPaymentsBuyRobuxLayer ~= "" then
            IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringPaymentsBuyRobuxLayer)
        end

        return v1
    end,
}