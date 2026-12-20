-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.postCartPricing
-- Decompile time: 3.20 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent

require(Parent.PurchasePromptLite)

local Promise = require(Parent_2.Promise)
require(Parent_2.types)

local UnifiedPurchaseTelemetry = require(Parent_2.Events.UnifiedPurchaseTelemetry)
local logUnifiedPurchaseTelemetryCounter = require(Parent_2.Utils.logUnifiedPurchaseTelemetryCounter)

local function buildCartPricingRequestBody(a1, a2) -- Line: 18; types: a1: table, a2: table?
    local v1 = {featureKey = "MARKETPLACE_CART", items = a1}

    if a2 ~= nil then
        v1.unselectedOffers = a2
    end

    return v1
end

return function(a1, a2, a3, a4, a5)
    -- Line: 32
    -- upvalues: Promise (val), logUnifiedPurchaseTelemetryCounter (val), UnifiedPurchaseTelemetry (val)
    -- types: a2: table?, a3: table?
    if a2 ~= nil and #a2 ~= 0 and a1.postCartPricing ~= nil then
        local postCartPricing = a1.postCartPricing
        local v1 = {featureKey = "MARKETPLACE_CART", items = a2}

        if a3 ~= nil then
            v1.unselectedOffers = a3
        end

        return ((postCartPricing(v1)):andThen(function(a1)
            -- Line: 48
            -- upvalues: logUnifiedPurchaseTelemetryCounter (upval), UnifiedPurchaseTelemetry (upval), a4 (val)
            -- upvalues: a5 (val)
            logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedCartPricingFetchSucceededCounter, a4, a5)
            return a1
        end)):catch(function(a1)
            -- Line: 56
            -- upvalues: logUnifiedPurchaseTelemetryCounter (upval), UnifiedPurchaseTelemetry (upval), a4 (val)
            -- upvalues: a5 (val)
            logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedCartPricingFetchFailedCounter, a4, a5)
            warn(string.format("postCartPricing failed: %s", (tostring(a1))))

            return nil
        end)
    end

    return Promise.resolve(nil)
end