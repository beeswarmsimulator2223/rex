-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.fetchInGameItemCartPricing
-- Decompile time: 8.18 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local InExperienceOffers = require(Parent.InExperienceOffers)
local Promise = require(PurchasePrompt.Promise)
local Network = require(PurchasePrompt.Services.Network)
local ExternalSettings = require(PurchasePrompt.Services.ExternalSettings)
local Thunk = require(PurchasePrompt.Thunk)

require(PurchasePrompt.types)

local postInGameItemCartPricing = require(PurchasePrompt.Network.postInGameItemCartPricing)
local MockPostInGameItemCartPricing = require(PurchasePrompt.Mocks.MockPostInGameItemCartPricing)
local FFlagMockCartPricingResponseInStudio = require(PurchasePrompt.Flags.FFlagMockCartPricingResponseInStudio)
local getInGameItemCartPricingRequestedItems = require(PurchasePrompt.Utils.getInGameItemCartPricingRequestedItems)
local getInGameItemProductIdentifier = require(PurchasePrompt.Utils.getInGameItemProductIdentifier)
local getFeatureKeyForSurface = require(PurchasePrompt.Utils.getFeatureKeyForSurface)
local getProductTypeFromRequestType = require(PurchasePrompt.Utils.getProductTypeFromRequestType)
local logUnifiedPurchaseTelemetryCounter = require(PurchasePrompt.Utils.logUnifiedPurchaseTelemetryCounter)
local UnifiedPurchaseTelemetry = require(PurchasePrompt.Events.UnifiedPurchaseTelemetry)
local SetCartPricingFetching = require(PurchasePrompt.Actions.SetCartPricingFetching)
local SetCartPricingResponse = require(PurchasePrompt.Actions.SetCartPricingResponse)
local SetCartPricingFetchFailed = require(PurchasePrompt.Actions.SetCartPricingFetchFailed)
local u87 = if not FFlagMockCartPricingResponseInStudio then {Network} else {Network, ExternalSettings}

local function resolveProductIdentifier(a1) -- Line: 39; upvalues: getInGameItemProductIdentifier (val)
    local promptRequest = a1.promptRequest

    if promptRequest == nil then
        return nil
    end

    return getInGameItemProductIdentifier(promptRequest.infoType, promptRequest.id)
end

return function(a1)
    -- Line: 47
    -- upvalues: Thunk (val), u87 (val), Network (val), FFlagMockCartPricingResponseInStudio (val)
    -- upvalues: ExternalSettings (val), MockPostInGameItemCartPricing (val), postInGameItemCartPricing (val)
    -- upvalues: getInGameItemCartPricingRequestedItems (val), resolveProductIdentifier (val), Promise (val)
    -- upvalues: Players (val), getFeatureKeyForSurface (val), InExperienceOffers (val)
    -- upvalues: getProductTypeFromRequestType (val), HttpService (val), SetCartPricingFetching (val)
    -- upvalues: SetCartPricingFetchFailed (val), SetCartPricingResponse (val), logUnifiedPurchaseTelemetryCounter (val)
    -- upvalues: UnifiedPurchaseTelemetry (val)
    -- types: a1: table?
    return Thunk.new(
        script.Name,
        u87,
        function(a1_2, a2)
            -- Line: 48
            -- upvalues: Network (upval), FFlagMockCartPricingResponseInStudio (upval), ExternalSettings (upval)
            -- upvalues: MockPostInGameItemCartPricing (upval), postInGameItemCartPricing (upval)
            -- upvalues: getInGameItemCartPricingRequestedItems (upval), resolveProductIdentifier (upval)
            -- upvalues: Promise (upval), Players (upval), getFeatureKeyForSurface (upval), InExperienceOffers (upval)
            -- upvalues: getProductTypeFromRequestType (upval), HttpService (upval), SetCartPricingFetching (upval)
            -- upvalues: a1 (val), SetCartPricingFetchFailed (upval), SetCartPricingResponse (upval)
            -- upvalues: logUnifiedPurchaseTelemetryCounter (upval), UnifiedPurchaseTelemetry (upval)
            local v1 = a2[Network]
            local v2 = a1_2:getState()
            local v3 = FFlagMockCartPricingResponseInStudio and a2[ExternalSettings].isStudio()
            local v4 = if not v3 then postInGameItemCartPricing else MockPostInGameItemCartPricing
            local v5 = getInGameItemCartPricingRequestedItems(resolveProductIdentifier(v2))

            if v5 ~= nil and #v5 ~= 0 then
                local UserId = Players.LocalPlayer.UserId
                local purchaseAnalyticsMetadata = v2.purchaseAnalyticsMetadata
                local surface = purchaseAnalyticsMetadata

                if surface then
                    surface = purchaseAnalyticsMetadata.surface
                end

                local v6 = getFeatureKeyForSurface(surface)

                if not v3 then
                    local v7 = InExperienceOffers.getOffersStore(false).getOffers(false)

                    if InExperienceOffers.Utils.getOffersForKey(v7, v6, InExperienceOffers.OfferStatuses.Available)
                        == nil then
                        return Promise.resolve(nil)
                    end
                end

                local u60 = getProductTypeFromRequestType(v2.promptRequest.requestType)
                local u65 = HttpService:GenerateGUID(false)

                a1_2:dispatch((SetCartPricingFetching(u65)))

                local function isCurrentRequest() -- Line: 93; upvalues: a1_2 (val), u65 (val)
                    local cartPricing = a1_2:getState().cartPricing
                    local v1 = false

                    if cartPricing ~= nil then
                        v1 = cartPricing.requestId == u65
                    end

                    return v1
                end

                return ((v4(v1, UserId, v6, v5, a1, surface, u60)):andThen(function(a1)
                    -- Line: 99
                    -- upvalues: a1_2 (val), u65 (val), SetCartPricingFetchFailed (upval)
                    -- upvalues: SetCartPricingResponse (upval)
                    local cartPricing = a1_2:getState().cartPricing
                    local v1 = false

                    if cartPricing ~= nil then
                        v1 = cartPricing.requestId == u65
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
                    -- Line: 114
                    -- upvalues: logUnifiedPurchaseTelemetryCounter (upval), UnifiedPurchaseTelemetry (upval)
                    -- upvalues: surface (val), u60 (val), a1_2 (val), u65 (val), SetCartPricingFetchFailed (upval)
                    logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedCartPricingHandlerErrorCounter, surface, u60)

                    local cartPricing = a1_2:getState().cartPricing
                    local v1 = false

                    if cartPricing ~= nil then
                        v1 = cartPricing.requestId == u65
                    end

                    if v1 then
                        a1_2:dispatch((SetCartPricingFetchFailed()))
                    end
                end)
            end

            return Promise.resolve(nil)
        end
    )
end