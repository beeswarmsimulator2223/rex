-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.postInGameItemCartPricing
-- Decompile time: 4.61 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent

require(Parent.PurchasePromptLite)

local Promise = require(Parent_2.Promise)
require(Parent_2.types)

local UnifiedPurchaseTelemetry = require(Parent_2.Events.UnifiedPurchaseTelemetry)
local logUnifiedPurchaseTelemetryCounter = require(Parent_2.Utils.logUnifiedPurchaseTelemetryCounter)

local function buildRequestBody(a1, a2, a3, a4) -- Line: 26; types: a1: number, a2: string, a3: table, a4: table?
    local v1 = {userId = a1, featureKey = a2, items = a3}

    if a4 ~= nil and #a4 > 0 then
        local v2 = {}

        for i, j in a4 do
            table.insert(
                v2,
                {selectionType = "OFFER_SELECTION_TYPE_EXCLUDED", offerId = j}
            )
        end

        v1.offerSelections = v2
    end

    return v1
end

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 52
    -- upvalues: Promise (val), buildRequestBody (val), logUnifiedPurchaseTelemetryCounter (val)
    -- upvalues: UnifiedPurchaseTelemetry (val)
    -- types: a2: number, a3: string, a4: table?, a5: table?
    if a4 ~= nil and #a4 ~= 0 and a1.postInGameItemCartPricing ~= nil then
        return ((a1.postInGameItemCartPricing((buildRequestBody(a2, a3, a4, a5)))):andThen(function(a1)
            -- Line: 72
            -- upvalues: logUnifiedPurchaseTelemetryCounter (upval), UnifiedPurchaseTelemetry (upval), a6 (val)
            -- upvalues: a7 (val)
            logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedCartPricingFetchSucceededCounter, a6, a7)
            return a1
        end)):catch(function(a1)
            -- Line: 80
            -- upvalues: logUnifiedPurchaseTelemetryCounter (upval), UnifiedPurchaseTelemetry (upval), a6 (val)
            -- upvalues: a7 (val)
            logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedCartPricingFetchFailedCounter, a6, a7)
            warn(string.format("postInGameItemCartPricing failed: %s", (tostring(a1))))

            return nil
        end)
    end

    return Promise.resolve(nil)
end