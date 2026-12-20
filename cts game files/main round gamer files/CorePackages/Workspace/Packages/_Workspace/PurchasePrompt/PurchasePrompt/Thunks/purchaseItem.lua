-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.purchaseItem
-- Decompile time: 51.07 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local HttpService = game:GetService("HttpService")
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local ExperienceAuthService = game:GetService("ExperienceAuthService")
local Parent = PurchasePrompt.Parent
local IAPExperience = require(Parent.IAPExperience)
local isEconomicRestrictionResponse = IAPExperience.Utility.isEconomicRestrictionResponse
local parseEconomicRestrictionsFailureReason = IAPExperience.Utility.parseEconomicRestrictionsFailureReason
local parseEconomicRestrictionsExpirationTimeInMinutes = IAPExperience.Utility.parseEconomicRestrictionsExpirationTimeInMinutes
local SetPromptState = require(PurchasePrompt.Actions.SetPromptState)
local StartPurchase = require(PurchasePrompt.Actions.StartPurchase)
local ErrorOccurred = require(PurchasePrompt.Actions.ErrorOccurred)
local SetEconomicRestrictionError = require(PurchasePrompt.Actions.SetEconomicRestrictionError)
local PurchaseFlow = require(PurchasePrompt.Enums.PurchaseFlow)
local PromptState = require(PurchasePrompt.Enums.PromptState)
local ItemType = require(PurchasePrompt.Enums.ItemType)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local RequestType = require(PurchasePrompt.Enums.RequestType)
local getToolAsset = require(PurchasePrompt.Network.getToolAsset)
local performPurchase = require(PurchasePrompt.Network.performPurchase)
local performPurchaseV2 = require(PurchasePrompt.Network.performPurchaseV2)
local performCreatorStorePurchase = require(PurchasePrompt.Network.performCreatorStorePurchase)
local Network = require(PurchasePrompt.Services.Network)
local Analytics = require(PurchasePrompt.Services.Analytics)
local ExternalSettings = require(PurchasePrompt.Services.ExternalSettings)
local isCreatorStoreAssetType = require(PurchasePrompt.Utils.isCreatorStoreAssetType)
local Thunk = require(PurchasePrompt.Thunk)
local Promise = require(PurchasePrompt.Promise)

require(PurchasePrompt.types)

local ProductTypeEnum = require(PurchasePrompt.types).ProductTypeEnum
local selectProductPrice = require(PurchasePrompt.Selectors.selectProductPrice)
local derivePurchaseOptionsFromCartPricingResponse = require(PurchasePrompt.Utils.derivePurchaseOptionsFromCartPricingResponse)
local mergeOfferIdsIntoPurchasePayload = require(PurchasePrompt.Utils.mergeOfferIdsIntoPurchasePayload)
local performLuaPurchase = require(PurchasePrompt.Thunks.performLuaPurchase)
local handlePriceChangedError = require(PurchasePrompt.Utils.handlePriceChangedError)
local completePurchase = require(script.Parent.completePurchase)
local completeRequest = require(script.Parent.completeRequest)
local hideWindow = require(script.Parent.hideWindow)
local GetFFlagEnableCreatorStorePurchasingCutover = require(PurchasePrompt.Flags.GetFFlagEnableCreatorStorePurchasingCutover)
local logUnifiedPurchaseTelemetryCounter = require(PurchasePrompt.Utils.logUnifiedPurchaseTelemetryCounter)
local reportPurchasePromptNonCollectiblePurchase = require(PurchasePrompt.Telemetry.reportPurchasePromptNonCollectiblePurchase)
local UnifiedPurchaseTelemetry = require(PurchasePrompt.Events.UnifiedPurchaseTelemetry)
local FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow = require(Parent.SharedFlags).FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow
local EngineFeatureEnablePurchasePayload = require(Parent.SharedFlags).EngineFeatureEnablePurchasePayload
local FFlagEnableUnifiedPurchaseFlowForDevSubs = require(Parent.SharedFlags).FFlagEnableUnifiedPurchaseFlowForDevSubs
local FFlagMockDevSubPurchaseInStudio = require(PurchasePrompt.Flags.FFlagMockDevSubPurchaseInStudio)
local FFlagPurchasePromptHandleEngineGcsChallenges = require(PurchasePrompt.Flags.FFlagPurchasePromptHandleEngineGcsChallenges)
local FFlagEnableMarketplacePurchaseDeepLinkAttribution = require(Parent.SharedFlags).FFlagEnableMarketplacePurchaseDeepLinkAttribution
local FFlagEnableNonCollectiblePurchaseCountersLua = require(Parent.SharedFlags).FFlagEnableNonCollectiblePurchaseCountersLua
local FFlagLuaAppsEnablePromptVIPServerPurchase = (require(Parent.SharedFlags)).FFlagLuaAppsEnablePromptVIPServerPurchase
local u199 = {Network, Analytics, ExternalSettings}

function isLuaPurchase(a1)
    -- Line: 80
    -- upvalues: ProductTypeEnum (val), FFlagEnableUnifiedPurchaseFlowForDevSubs (val)
    -- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (val)
    local v1

    if a1 == nil then
        return false
    end

    if a1.kind ~= ProductTypeEnum.Product then
        v1 = true

        if a1.kind ~= ProductTypeEnum.Experience then
            v1 = true

            if a1.kind ~= ProductTypeEnum.Look then
                if not FFlagEnableUnifiedPurchaseFlowForDevSubs then
                    v1 = FFlagLuaAppsEnablePromptVIPServerPurchase
                        and a1.kind == ProductTypeEnum.VIPServer
                else
                    v1 = true

                    if a1.kind ~= ProductTypeEnum.DeveloperSubscription then
                        v1 = FFlagLuaAppsEnablePromptVIPServerPurchase
                            and a1.kind == ProductTypeEnum.VIPServer
                    end
                end
            end
        end
    else
        v1 = true

        if a1.universeId == nil then
            v1 = true

            if a1.kind ~= ProductTypeEnum.Experience then
                v1 = true

                if a1.kind ~= ProductTypeEnum.Look then
                    if not FFlagEnableUnifiedPurchaseFlowForDevSubs then
                        v1 = FFlagLuaAppsEnablePromptVIPServerPurchase
                            and a1.kind == ProductTypeEnum.VIPServer
                    else
                        v1 = true

                        if a1.kind ~= ProductTypeEnum.DeveloperSubscription then
                            v1 = FFlagLuaAppsEnablePromptVIPServerPurchase
                                and a1.kind == ProductTypeEnum.VIPServer
                        end
                    end
                end
            end
        end
    end

    return v1
end

local function closePromptAfterChallengeCancelled(a1, a2)
    -- Line: 96
    -- upvalues: PurchaseFlow (val), completeRequest (val), hideWindow (val)
    -- types: a1: table
    if a2 ~= PurchaseFlow.RobuxUpsellV2 and a2 ~= PurchaseFlow.LargeRobuxUpsell then
        a1:dispatch((hideWindow()))
        return
    end

    a1:dispatch((completeRequest()))
end

return function()
    -- Line: 106
    -- upvalues: Thunk (val), u199 (val), Network (val), ExternalSettings (val), Analytics (val)
    -- upvalues: logUnifiedPurchaseTelemetryCounter (val), UnifiedPurchaseTelemetry (val), StartPurchase (val)
    -- upvalues: Workspace (val), RequestType (val), ExperienceAuthService (val), completePurchase (val)
    -- upvalues: PurchaseFlow (val), SetPromptState (val), PromptState (val), HttpService (val)
    -- upvalues: selectProductPrice (val), derivePurchaseOptionsFromCartPricingResponse (val)
    -- upvalues: FFlagEnableMarketplacePurchaseDeepLinkAttribution (val), FFlagMockDevSubPurchaseInStudio (val)
    -- upvalues: FFlagEnableUnifiedPurchaseFlowForDevSubs (val), ProductTypeEnum (val), performLuaPurchase (val)
    -- upvalues: GetFFlagEnableCreatorStorePurchasingCutover (val), isCreatorStoreAssetType (val)
    -- upvalues: performCreatorStorePurchase (val), Promise (val), ErrorOccurred (val), performPurchaseV2 (val)
    -- upvalues: FFlagPurchasePromptHandleEngineGcsChallenges (val), PurchaseError (val), completeRequest (val)
    -- upvalues: hideWindow (val), isEconomicRestrictionResponse (val), parseEconomicRestrictionsFailureReason (val)
    -- upvalues: parseEconomicRestrictionsExpirationTimeInMinutes (val), SetEconomicRestrictionError (val)
    -- upvalues: handlePriceChangedError (val), FFlagEnableNonCollectiblePurchaseCountersLua (val)
    -- upvalues: reportPurchasePromptNonCollectiblePurchase (val)
    -- upvalues: FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow (val)
    -- upvalues: EngineFeatureEnablePurchasePayload (val), mergeOfferIdsIntoPurchasePayload (val), performPurchase (val)
    -- upvalues: ItemType (val), getToolAsset (val), Players (val)
    return Thunk.new(
        script.Name,
        u199,
        function(a1, a2)
            -- Line: 107
            -- upvalues: Network (upval), ExternalSettings (upval), Analytics (upval)
            -- upvalues: logUnifiedPurchaseTelemetryCounter (upval), UnifiedPurchaseTelemetry (upval)
            -- upvalues: StartPurchase (upval), Workspace (upval), RequestType (upval), ExperienceAuthService (upval)
            -- upvalues: completePurchase (upval), PurchaseFlow (upval), SetPromptState (upval), PromptState (upval)
            -- upvalues: HttpService (upval), selectProductPrice (upval)
            -- upvalues: derivePurchaseOptionsFromCartPricingResponse (upval)
            -- upvalues: FFlagEnableMarketplacePurchaseDeepLinkAttribution (upval)
            -- upvalues: FFlagMockDevSubPurchaseInStudio (upval), FFlagEnableUnifiedPurchaseFlowForDevSubs (upval)
            -- upvalues: ProductTypeEnum (upval), performLuaPurchase (upval)
            -- upvalues: GetFFlagEnableCreatorStorePurchasingCutover (upval), isCreatorStoreAssetType (upval)
            -- upvalues: performCreatorStorePurchase (upval), Promise (upval), ErrorOccurred (upval)
            -- upvalues: performPurchaseV2 (upval), FFlagPurchasePromptHandleEngineGcsChallenges (upval)
            -- upvalues: PurchaseError (upval), completeRequest (upval), hideWindow (upval)
            -- upvalues: isEconomicRestrictionResponse (upval), parseEconomicRestrictionsFailureReason (upval)
            -- upvalues: parseEconomicRestrictionsExpirationTimeInMinutes (upval), SetEconomicRestrictionError (upval)
            -- upvalues: handlePriceChangedError (upval), FFlagEnableNonCollectiblePurchaseCountersLua (upval)
            -- upvalues: reportPurchasePromptNonCollectiblePurchase (upval)
            -- upvalues: FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow (upval)
            -- upvalues: EngineFeatureEnablePurchasePayload (upval), mergeOfferIdsIntoPurchasePayload (upval)
            -- upvalues: performPurchase (upval), ItemType (upval), getToolAsset (upval), Players (upval)
            local v1
            local u3 = a2[Network]
            local v2 = a2[ExternalSettings]
            local u7 = a2[Analytics]
            local v3 = a1:getState()
            local purchaseFlow = v3.purchaseFlow
            local requestType = v3.promptRequest.requestType

            if v3.cartPricing ~= nil and v3.cartPricing.isFetching then
                local purchaseAnalyticsMetadata = v3.purchaseAnalyticsMetadata
                logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedCartPricingBuyBlockedWhileFetchingCounter, purchaseAnalyticsMetadata and purchaseAnalyticsMetadata.surface, purchaseAnalyticsMetadata and purchaseAnalyticsMetadata.productType)

                return
            end

            local u36 = v2.getPlatform()
            a1:dispatch((StartPurchase(Workspace.DistributedGameTime)))

            if a1:getState().isUserEligibleForUnifiedPurchaseFlow then
                logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedProductPurchaseModalPurchaseAttemptedCounter, v3.purchaseAnalyticsMetadata.surface, v3.purchaseAnalyticsMetadata.productType)

                if v3.purchaseCallbacks and v3.purchaseCallbacks.onPurchaseAttempt then
                    v3.purchaseCallbacks.onPurchaseAttempt()
                end
            end

            if requestType == RequestType.AvatarCreationFee then
                local v4 = {
                    avatarName = v3.productInfo.name,
                    avatarDescription = v3.productInfo.description,
                    priceFromToken = v3.productInfo.price,
                }
                v1 = {Enum.ExperienceAuthScope.CreatorAssetsCreate}

                ExperienceAuthService:ScopeCheckUIComplete(v3.promptRequest.id, v1, Enum.ScopeCheckResult.ConsentAccepted, v4)
                u7.signalAvatarCreationPurchaseSubmit()
                a1:dispatch((completePurchase()))

                return
            end

            if purchaseFlow == PurchaseFlow.RobuxUpsellV2
                or purchaseFlow == PurchaseFlow.LargeRobuxUpsell then
                a1:dispatch((SetPromptState(PromptState.PurchaseInProgress)))
            end

            local u114 = a1:getState()
            v1 = HttpService:GenerateGUID(false)
            local id = u114.promptRequest.id
            local infoType = u114.promptRequest.infoType
            local equipIfPurchased = u114.promptRequest.equipIfPurchased
            local isRobloxPurchase = u114.promptRequest.isRobloxPurchase
            local purchaseAuthToken = u114.promptRequest.purchaseAuthToken
            local idempotencyKey = u114.promptRequest.idempotencyKey
            local collectibleItemId = u114.promptRequest.collectibleItemId
            local collectibleItemInstanceId = u114.promptRequest.collectibleItemInstanceId
            local collectibleProductId = u114.promptRequest.collectibleProductId
            local u140 = selectProductPrice(u114)
            local assetTypeId = u114.productInfo.assetTypeId
            local assetType = u114.productInfo.assetType
            local productId = u114.productInfo.productId
            local collectibleItemId_2 = u114.productInfo.collectibleItemId
            local collectibleProductId_2 = u114.productInfo.collectibleProductId
            local v5 = derivePurchaseOptionsFromCartPricingResponse(u114.cartPricing and u114.cartPricing.response)

            if FFlagEnableMarketplacePurchaseDeepLinkAttribution then
                local productPayload = u114.productPayload and u114.productPayload.deepLinkId

                if productPayload ~= nil and productPayload ~= "" then
                    v5 = v5 or {}
                    v5.DeepLinkId = productPayload
                end
            end

            local itemType = u114.productInfo.itemType
            u7.signalProductPurchaseConfirmed(productId, u114.requestType)

            local v6 = collectibleItemId

            if v6 then
                v6 = false

                if collectibleItemId ~= "" then
                    v6 = infoType == Enum.InfoType.Bundle
                end
            end

            if isLuaPurchase(u114.productPayload) then
                if FFlagMockDevSubPurchaseInStudio
                    and FFlagEnableUnifiedPurchaseFlowForDevSubs
                    and u114.productPayload.kind == ProductTypeEnum.DeveloperSubscription
                    and v2.isStudio() then
                    a1:dispatch((completePurchase()))
                    return
                end

                a1:dispatch((performLuaPurchase()))

                return
            end

            if GetFFlagEnableCreatorStorePurchasingCutover() and isCreatorStoreAssetType(assetType) then
                return ((performCreatorStorePurchase(u3, productId, assetType)):andThen(function(a1_2)
                    -- Line: 248
                    -- upvalues: a1 (val), completePurchase (upval), u7 (val), id (val), infoType (val), u140 (val)
                    -- upvalues: Promise (upval)
                    a1:dispatch((completePurchase()))
                    u7.signalPurchaseSuccess(id, infoType, u140, a1_2)

                    return Promise.resolve()
                end)):catch(function(a1_2) -- Line: 257; upvalues: a1 (val), ErrorOccurred (upval)
                    a1:dispatch((ErrorOccurred(a1_2)))
                end)
            end

            if v6 then
                return ((performPurchaseV2(u3, infoType, productId, u140, v1, isRobloxPurchase, collectibleItemId, collectibleProductId, idempotencyKey, purchaseAuthToken, collectibleItemInstanceId, v5)):andThen(function(a1_2)
                    -- Line: 275
                    -- upvalues: a1 (val), completePurchase (upval), u7 (val), id (val), infoType (val), u140 (val)
                    -- upvalues: Promise (upval)
                    a1:dispatch((completePurchase(a1_2)))
                    u7.signalPurchaseSuccess(id, infoType, u140, a1_2)

                    return Promise.resolve()
                end)):catch(function(a1_2)
                    -- Line: 282
                    -- upvalues: FFlagPurchasePromptHandleEngineGcsChallenges (upval), PurchaseError (upval), a1 (val)
                    -- upvalues: purchaseFlow (val), PurchaseFlow (upval), completeRequest (upval), hideWindow (upval)
                    -- upvalues: isEconomicRestrictionResponse (upval), parseEconomicRestrictionsFailureReason (upval)
                    -- upvalues: parseEconomicRestrictionsExpirationTimeInMinutes (upval)
                    -- upvalues: SetEconomicRestrictionError (upval), ErrorOccurred (upval)
                    -- upvalues: handlePriceChangedError (upval), u114 (val), u7 (val), productId (val), infoType (val)
                    -- upvalues: u36 (val)
                    local TwoFactorNeededSettings, v1

                    if FFlagPurchasePromptHandleEngineGcsChallenges
                        and a1_2 == PurchaseError.ChallengeCancelled then
                        v1 = a1

                        if purchaseFlow ~= PurchaseFlow.RobuxUpsellV2
                            and purchaseFlow ~= PurchaseFlow.LargeRobuxUpsell then
                            v1:dispatch((hideWindow()))
                            return
                        end

                        v1:dispatch((completeRequest()))

                        return
                    end

                    if isEconomicRestrictionResponse(a1_2) then
                        v1 = parseEconomicRestrictionsFailureReason(a1_2)
                        local v2 = parseEconomicRestrictionsExpirationTimeInMinutes(a1_2)

                        a1:dispatch((SetEconomicRestrictionError(v1, v2)))
                        a1:dispatch((ErrorOccurred(PurchaseError.EconomicRestriction)))

                        return
                    end

                    v1 = handlePriceChangedError
                    local productPayload = u114.productPayload and u114.productPayload.kind

                    if v1(a1, a1_2, productPayload) then
                        return
                    end

                    if a1_2 ~= PurchaseError.TwoFactorNeeded then
                        TwoFactorNeededSettings = a1_2
                    else
                        u7.signalTwoSVSettingsErrorShown(productId, infoType)

                        TwoFactorNeededSettings = if u36 == Enum.Platform.Windows then
                            PurchaseError.TwoFactorNeededSettings
                        else
                            if u36 ~= Enum.Platform.OSX then
                                a1_2
                            else
                                PurchaseError.TwoFactorNeededSettings
                    end

                    a1:dispatch((ErrorOccurred(TwoFactorNeededSettings)))
                end)
            end

            if collectibleItemInstanceId and collectibleItemInstanceId ~= "" then
                return ((performPurchaseV2(u3, infoType, productId, u140, v1, isRobloxPurchase, collectibleItemId, collectibleProductId, idempotencyKey, purchaseAuthToken, collectibleItemInstanceId, v5)):andThen(function(a1_2)
                    -- Line: 275
                    -- upvalues: a1 (val), completePurchase (upval), u7 (val), id (val), infoType (val), u140 (val)
                    -- upvalues: Promise (upval)
                    a1:dispatch((completePurchase(a1_2)))
                    u7.signalPurchaseSuccess(id, infoType, u140, a1_2)

                    return Promise.resolve()
                end)):catch(function(a1_2)
                    -- Line: 282
                    -- upvalues: FFlagPurchasePromptHandleEngineGcsChallenges (upval), PurchaseError (upval), a1 (val)
                    -- upvalues: purchaseFlow (val), PurchaseFlow (upval), completeRequest (upval), hideWindow (upval)
                    -- upvalues: isEconomicRestrictionResponse (upval), parseEconomicRestrictionsFailureReason (upval)
                    -- upvalues: parseEconomicRestrictionsExpirationTimeInMinutes (upval)
                    -- upvalues: SetEconomicRestrictionError (upval), ErrorOccurred (upval)
                    -- upvalues: handlePriceChangedError (upval), u114 (val), u7 (val), productId (val), infoType (val)
                    -- upvalues: u36 (val)
                    local TwoFactorNeededSettings, v1

                    if FFlagPurchasePromptHandleEngineGcsChallenges
                        and a1_2 == PurchaseError.ChallengeCancelled then
                        v1 = a1

                        if purchaseFlow ~= PurchaseFlow.RobuxUpsellV2
                            and purchaseFlow ~= PurchaseFlow.LargeRobuxUpsell then
                            v1:dispatch((hideWindow()))
                            return
                        end

                        v1:dispatch((completeRequest()))

                        return
                    end

                    if isEconomicRestrictionResponse(a1_2) then
                        v1 = parseEconomicRestrictionsFailureReason(a1_2)
                        local v2 = parseEconomicRestrictionsExpirationTimeInMinutes(a1_2)

                        a1:dispatch((SetEconomicRestrictionError(v1, v2)))
                        a1:dispatch((ErrorOccurred(PurchaseError.EconomicRestriction)))

                        return
                    end

                    v1 = handlePriceChangedError
                    local productPayload = u114.productPayload and u114.productPayload.kind

                    if v1(a1, a1_2, productPayload) then
                        return
                    end

                    if a1_2 ~= PurchaseError.TwoFactorNeeded then
                        TwoFactorNeededSettings = a1_2
                    else
                        u7.signalTwoSVSettingsErrorShown(productId, infoType)

                        TwoFactorNeededSettings = if u36 == Enum.Platform.Windows then
                            PurchaseError.TwoFactorNeededSettings
                        else
                            if u36 ~= Enum.Platform.OSX then
                                a1_2
                            else
                                PurchaseError.TwoFactorNeededSettings
                    end

                    a1:dispatch((ErrorOccurred(TwoFactorNeededSettings)))
                end)
            end

            if FFlagEnableNonCollectiblePurchaseCountersLua then
                if collectibleItemId_2 == nil or collectibleItemId_2 == "" then
                    reportPurchasePromptNonCollectiblePurchase(infoType, u114.productInfo)
                end
            end

            local v7 = nil

            if FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow then
                v7 = u114.productPayload and u114.productPayload.timedOptionDays
            end

            local v8 = nil

            if EngineFeatureEnablePurchasePayload then
                v8 = u114.productPayload and u114.productPayload.purchasePayload
                v8 = mergeOfferIdsIntoPurchasePayload(v8, v5)
            end

            return ((performPurchase(u3, infoType, productId, u140, v1, isRobloxPurchase, collectibleItemId_2, collectibleProductId_2, idempotencyKey, purchaseAuthToken, if not FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow then nil else v7, if not EngineFeatureEnablePurchasePayload then nil else v8, v5)):andThen(function(a1_2)
                -- Line: 345
                -- upvalues: a1 (val), completePurchase (upval), itemType (val), ItemType (upval), u7 (val), id (val)
                -- upvalues: infoType (val), u140 (val), equipIfPurchased (val), assetTypeId (val), getToolAsset (upval)
                -- upvalues: u3 (val), Players (upval), Promise (upval)
                a1:dispatch((completePurchase(a1_2)))

                if itemType ~= ItemType.Bundle then
                    u7.signalPurchaseSuccess(id, infoType, u140, a1_2)
                end

                if equipIfPurchased and assetTypeId == 19 then
                    return (getToolAsset(u3, id)):andThen(function(a1) -- Line: 354; upvalues: Players (upval)
                        if a1 then
                            a1.Parent = Players.LocalPlayer.Backpack
                        end
                    end)
                end

                return Promise.resolve()
            end)):catch(function(a1_2)
                -- Line: 363
                -- upvalues: FFlagPurchasePromptHandleEngineGcsChallenges (upval), PurchaseError (upval), a1 (val)
                -- upvalues: purchaseFlow (val), PurchaseFlow (upval), completeRequest (upval), hideWindow (upval)
                -- upvalues: isEconomicRestrictionResponse (upval), parseEconomicRestrictionsFailureReason (upval)
                -- upvalues: parseEconomicRestrictionsExpirationTimeInMinutes (upval)
                -- upvalues: SetEconomicRestrictionError (upval), ErrorOccurred (upval), handlePriceChangedError (upval)
                -- upvalues: u114 (val), u7 (val), productId (val), infoType (val), u36 (val)
                local TwoFactorNeededSettings, v1

                if FFlagPurchasePromptHandleEngineGcsChallenges and a1_2 == PurchaseError.ChallengeCancelled then
                    v1 = a1

                    if purchaseFlow ~= PurchaseFlow.RobuxUpsellV2
                        and purchaseFlow ~= PurchaseFlow.LargeRobuxUpsell then
                        v1:dispatch((hideWindow()))
                        return
                    end

                    v1:dispatch((completeRequest()))

                    return
                end

                if isEconomicRestrictionResponse(a1_2) then
                    v1 = parseEconomicRestrictionsFailureReason(a1_2)
                    local v2 = parseEconomicRestrictionsExpirationTimeInMinutes(a1_2)

                    a1:dispatch((SetEconomicRestrictionError(v1, v2)))
                    a1:dispatch((ErrorOccurred(PurchaseError.EconomicRestriction)))

                    return
                end

                v1 = handlePriceChangedError
                local productPayload = u114.productPayload and u114.productPayload.kind

                if v1(a1, a1_2, productPayload) then
                    return
                end

                if a1_2 ~= PurchaseError.TwoFactorNeeded then
                    TwoFactorNeededSettings = a1_2
                else
                    u7.signalTwoSVSettingsErrorShown(productId, infoType)

                    TwoFactorNeededSettings = if u36 == Enum.Platform.Windows then
                        PurchaseError.TwoFactorNeededSettings
                    else
                        if u36 ~= Enum.Platform.OSX then
                            a1_2
                        else
                            PurchaseError.TwoFactorNeededSettings
                end

                a1:dispatch((ErrorOccurred(TwoFactorNeededSettings)))
            end)
        end
    )
end