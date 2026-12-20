-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.fetchCartPricing
-- Decompile time: 14.11 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local HttpService = game:GetService("HttpService")
local Promise = require(PurchasePrompt.Promise)
local Network = require(PurchasePrompt.Services.Network)
local Thunk = require(PurchasePrompt.Thunk)
local postCartPricing = require(PurchasePrompt.Network.postCartPricing)
local getCartPricingRequestedItemsForCartPricing = require(PurchasePrompt.Utils.getCartPricingRequestedItemsForCartPricing)
local getProductTypeFromRequestType = require(PurchasePrompt.Utils.getProductTypeFromRequestType)
local logUnifiedPurchaseTelemetryCounter = require(PurchasePrompt.Utils.logUnifiedPurchaseTelemetryCounter)
local UnifiedPurchaseTelemetry = require(PurchasePrompt.Events.UnifiedPurchaseTelemetry)
local FFlagEnableFetchCartPricingDuringInExperience = require(PurchasePrompt.Parent.SharedFlags).FFlagEnableFetchCartPricingDuringInExperience
local u50 = game:DefineFastFlag("DisableInExpMarketplaceOffersTemp", false)
local SetCartPricingFetching = require(PurchasePrompt.Actions.SetCartPricingFetching)
local SetCartPricingResponse = require(PurchasePrompt.Actions.SetCartPricingResponse)
local SetCartPricingFetchFailed = require(PurchasePrompt.Actions.SetCartPricingFetchFailed)
local u63 = {Network}

local function resolveCollectibleItemId(a1) -- Line: 36
    local productInfo = a1.productInfo

    if productInfo ~= nil
        and type(productInfo.collectibleItemId) == "string"
        and productInfo.collectibleItemId ~= "" then
        return productInfo.collectibleItemId
    end

    local promptRequest = a1.promptRequest
    local collectibleItemId_2 = promptRequest and promptRequest.collectibleItemId

    if type(collectibleItemId_2) == "string" and collectibleItemId_2 ~= "" then
        return collectibleItemId_2
    end

    return nil
end

return function(a1, a2)
    -- Line: 53
    -- upvalues: Thunk (val), u63 (val), Network (val), FFlagEnableFetchCartPricingDuringInExperience (val)
    -- upvalues: getCartPricingRequestedItemsForCartPricing (val), Promise (val), getProductTypeFromRequestType (val)
    -- upvalues: HttpService (val), SetCartPricingFetching (val), postCartPricing (val), u50 (val)
    -- upvalues: SetCartPricingFetchFailed (val), SetCartPricingResponse (val), logUnifiedPurchaseTelemetryCounter (val)
    -- upvalues: UnifiedPurchaseTelemetry (val)
    -- types: a1: table?, a2: string?
    return Thunk.new(
        script.Name,
        u63,
        function(a1_2, a2_2)
            -- Line: 54
            -- upvalues: Network (upval), FFlagEnableFetchCartPricingDuringInExperience (upval)
            -- upvalues: getCartPricingRequestedItemsForCartPricing (upval), a2 (val), Promise (upval)
            -- upvalues: getProductTypeFromRequestType (upval), HttpService (upval), SetCartPricingFetching (upval)
            -- upvalues: postCartPricing (upval), a1 (val), u50 (upval), SetCartPricingFetchFailed (upval)
            -- upvalues: SetCartPricingResponse (upval), logUnifiedPurchaseTelemetryCounter (upval)
            -- upvalues: UnifiedPurchaseTelemetry (upval)
            local collectibleItemId_2, collectibleItemId_3, collectibleItemId_5, isCurrentRequest, productInfo,
                productInfo_2, promptRequest, promptRequest_2, purchaseAnalyticsMetadata, surface, u71, u76, v1
            local v2 = a2_2[Network]
            local v3 = a1_2:getState()

            if FFlagEnableFetchCartPricingDuringInExperience then
                v1 = getCartPricingRequestedItemsForCartPricing

                if not FFlagEnableFetchCartPricingDuringInExperience then
                    productInfo_2 = v3.productInfo

                    if productInfo_2 == nil
                        or type(productInfo_2.collectibleItemId) ~= "string"
                        or productInfo_2.collectibleItemId == "" then
                        promptRequest_2 = v3.promptRequest
                        collectibleItemId_5 = promptRequest_2 and promptRequest_2.collectibleItemId
                        collectibleItemId_2 = if type(collectibleItemId_5) ~= "string" then
                            nil
                        else
                            if collectibleItemId_5 == "" then nil else collectibleItemId_5
                    else
                        collectibleItemId_2 = productInfo_2.collectibleItemId
                    end
                else
                    collectibleItemId_2 = a2

                    if not collectibleItemId_2 then
                        productInfo = v3.productInfo

                        if productInfo == nil
                            or type(productInfo.collectibleItemId) ~= "string"
                            or productInfo.collectibleItemId == "" then
                            promptRequest = v3.promptRequest
                            collectibleItemId_3 = promptRequest and promptRequest.collectibleItemId
                            collectibleItemId_2 = if type(collectibleItemId_3) ~= "string" then
                                nil
                            else
                                if collectibleItemId_3 == "" then nil else collectibleItemId_3
                        else
                            collectibleItemId_2 = productInfo.collectibleItemId
                        end
                    end
                end

                v1 = v1(collectibleItemId_2, v3.productPayload, v3.productInfo)

                if v1 ~= nil and #v1 ~= 0 then
                    purchaseAnalyticsMetadata = v3.purchaseAnalyticsMetadata
                    surface = purchaseAnalyticsMetadata

                    if surface then
                        surface = purchaseAnalyticsMetadata.surface
                    end

                    u71 = getProductTypeFromRequestType(v3.promptRequest.requestType)
                    u76 = HttpService:GenerateGUID(false)

                    a1_2:dispatch((SetCartPricingFetching(u76)))

                    function isCurrentRequest() -- Line: 92; upvalues: a1_2 (val), u76 (val)
                        local cartPricing = a1_2:getState().cartPricing
                        local v1 = false

                        if cartPricing ~= nil then
                            v1 = cartPricing.requestId == u76
                        end

                        return v1
                    end

                    return ((postCartPricing(v2, v1, a1, surface, u71)):andThen(function(a1)
                        -- Line: 98
                        -- upvalues: u50 (upval), a2 (upval), a1_2 (val), SetCartPricingFetchFailed (upval), u76 (val)
                        -- upvalues: SetCartPricingResponse (upval)
                        if u50 and a2 then
                            a1_2:dispatch((SetCartPricingFetchFailed()))
                            return nil
                        end

                        local cartPricing = a1_2:getState().cartPricing
                        local v1 = false

                        if cartPricing ~= nil then
                            v1 = cartPricing.requestId == u76
                        end

                        if not v1 then
                            return nil
                        end

                        if a1 == nil then
                            a1_2:dispatch((SetCartPricingFetchFailed()))
                            return nil
                        end

                        a1_2:dispatch((SetCartPricingResponse(a1)))

                        return a1
                    end)):catch(function()
                        -- Line: 117
                        -- upvalues: logUnifiedPurchaseTelemetryCounter (upval), UnifiedPurchaseTelemetry (upval)
                        -- upvalues: surface (val), u71 (val), a1_2 (val), u76 (val), SetCartPricingFetchFailed (upval)
                        logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedCartPricingHandlerErrorCounter, surface, u71)

                        local cartPricing = a1_2:getState().cartPricing
                        local v1 = false

                        if cartPricing ~= nil then
                            v1 = cartPricing.requestId == u76
                        end

                        if v1 then
                            a1_2:dispatch((SetCartPricingFetchFailed()))
                        end
                    end)
                end

                if FFlagEnableFetchCartPricingDuringInExperience then
                    return Promise.resolve(nil)
                end

                return nil
            end

            local purchaseOptions = v3.purchaseOptions

            if purchaseOptions ~= nil and purchaseOptions.shouldFetchCartPricing then
                v1 = getCartPricingRequestedItemsForCartPricing

                if not FFlagEnableFetchCartPricingDuringInExperience then
                    productInfo_2 = v3.productInfo

                    if productInfo_2 == nil
                        or type(productInfo_2.collectibleItemId) ~= "string"
                        or productInfo_2.collectibleItemId == "" then
                        promptRequest_2 = v3.promptRequest
                        collectibleItemId_5 = promptRequest_2 and promptRequest_2.collectibleItemId
                        collectibleItemId_2 = if type(collectibleItemId_5) ~= "string" then
                            nil
                        else
                            if collectibleItemId_5 == "" then nil else collectibleItemId_5
                    else
                        collectibleItemId_2 = productInfo_2.collectibleItemId
                    end
                else
                    collectibleItemId_2 = a2

                    if not collectibleItemId_2 then
                        productInfo = v3.productInfo

                        if productInfo == nil
                            or type(productInfo.collectibleItemId) ~= "string"
                            or productInfo.collectibleItemId == "" then
                            promptRequest = v3.promptRequest
                            collectibleItemId_3 = promptRequest and promptRequest.collectibleItemId
                            collectibleItemId_2 = if type(collectibleItemId_3) ~= "string" then
                                nil
                            else
                                if collectibleItemId_3 == "" then nil else collectibleItemId_3
                        else
                            collectibleItemId_2 = productInfo.collectibleItemId
                        end
                    end
                end

                v1 = v1(collectibleItemId_2, v3.productPayload, v3.productInfo)

                if v1 ~= nil and #v1 ~= 0 then
                    purchaseAnalyticsMetadata = v3.purchaseAnalyticsMetadata
                    surface = purchaseAnalyticsMetadata

                    if surface then
                        surface = purchaseAnalyticsMetadata.surface
                    end

                    u71 = getProductTypeFromRequestType(v3.promptRequest.requestType)
                    u76 = HttpService:GenerateGUID(false)

                    a1_2:dispatch((SetCartPricingFetching(u76)))

                    function isCurrentRequest() -- Line: 92; upvalues: a1_2 (val), u76 (val)
                        local cartPricing = a1_2:getState().cartPricing
                        local v1 = false

                        if cartPricing ~= nil then
                            v1 = cartPricing.requestId == u76
                        end

                        return v1
                    end

                    return ((postCartPricing(v2, v1, a1, surface, u71)):andThen(function(a1)
                        -- Line: 98
                        -- upvalues: u50 (upval), a2 (upval), a1_2 (val), SetCartPricingFetchFailed (upval), u76 (val)
                        -- upvalues: SetCartPricingResponse (upval)
                        if u50 and a2 then
                            a1_2:dispatch((SetCartPricingFetchFailed()))
                            return nil
                        end

                        local cartPricing = a1_2:getState().cartPricing
                        local v1 = false

                        if cartPricing ~= nil then
                            v1 = cartPricing.requestId == u76
                        end

                        if not v1 then
                            return nil
                        end

                        if a1 == nil then
                            a1_2:dispatch((SetCartPricingFetchFailed()))
                            return nil
                        end

                        a1_2:dispatch((SetCartPricingResponse(a1)))

                        return a1
                    end)):catch(function()
                        -- Line: 117
                        -- upvalues: logUnifiedPurchaseTelemetryCounter (upval), UnifiedPurchaseTelemetry (upval)
                        -- upvalues: surface (val), u71 (val), a1_2 (val), u76 (val), SetCartPricingFetchFailed (upval)
                        logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedCartPricingHandlerErrorCounter, surface, u71)

                        local cartPricing = a1_2:getState().cartPricing
                        local v1 = false

                        if cartPricing ~= nil then
                            v1 = cartPricing.requestId == u76
                        end

                        if v1 then
                            a1_2:dispatch((SetCartPricingFetchFailed()))
                        end
                    end)
                end

                if FFlagEnableFetchCartPricingDuringInExperience then
                    return Promise.resolve(nil)
                end

                return nil
            end

            return nil
        end
    )
end