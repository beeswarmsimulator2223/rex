-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.initiatePurchase
-- Decompile time: 224.24 ms

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local SharedFlags = require(Parent.SharedFlags)

require(PurchasePrompt.Actions.SetABVariation)

local ErrorOccurred = require(PurchasePrompt.Actions.ErrorOccurred)
local RequestAssetPurchase = require(PurchasePrompt.Actions.RequestAssetPurchase)
local RequestGamepassPurchase = require(PurchasePrompt.Actions.RequestGamepassPurchase)
local RequestProductPurchase = require(PurchasePrompt.Actions.RequestProductPurchase)
local SetPurchaseFlowUUID = require(PurchasePrompt.Actions.SetPurchaseFlowUUID)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)

require(PurchasePrompt.Misc.Constants)

local Network = require(PurchasePrompt.Services.Network)
local deprecated_GetProductInfo = require(PurchasePrompt.Network.deprecated_GetProductInfo)
local getProductInfo = require(PurchasePrompt.Network.getProductInfo)
local getBalanceInfo = require(PurchasePrompt.Network.getBalanceInfo)
local getIsAlreadyOwned = require(PurchasePrompt.Network.getIsAlreadyOwned)
local ExternalSettings = require(PurchasePrompt.Services.ExternalSettings)
local hasPendingRequest = require(PurchasePrompt.Utils.hasPendingRequest)
local Promise = require(PurchasePrompt.Promise)
local Thunk = require(PurchasePrompt.Thunk)
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local Logging = require(Parent.AppCommonLib).Logging
local LoggingProtocol = require(Parent.LoggingProtocol)
local ProductTypeEnum = require(PurchasePrompt.types).ProductTypeEnum
local RequestExperiencePurchase = require(PurchasePrompt.Actions.RequestExperiencePurchase)
local RequestLookPurchase = require(PurchasePrompt.Actions.RequestLookPurchase)
local RequestRobuxUpsellPurchase = require(PurchasePrompt.Actions.RequestRobuxUpsellPurchase)
local RequestDeveloperSubscriptionPurchase = require(PurchasePrompt.Actions.RequestDeveloperSubscriptionPurchase)
local RequestVIPServerPurchase = require(PurchasePrompt.Actions.RequestVIPServerPurchase)
local FFlagEnableUnifiedPurchaseFlowForDevSubs = require(PurchasePrompt.Parent.SharedFlags).FFlagEnableUnifiedPurchaseFlowForDevSubs
local SetIsUserEligibleForUnifiedPurchaseFlow = require(PurchasePrompt.Actions.SetIsUserEligibleForUnifiedPurchaseFlow)
local SetPromptState = require(PurchasePrompt.Actions.SetPromptState)
local PromptState = require(PurchasePrompt.Enums.PromptState)
local SetProductPayload = require(PurchasePrompt.Actions.SetProductPayload)
local resolvePromptState = require(script.Parent.resolvePromptState)
local fetchCartPricing = require(script.Parent.fetchCartPricing)
local fetchInGameItemCartPricing = require(script.Parent.fetchInGameItemCartPricing)
local FFlagMockCartPricingResponseInStudio = require(PurchasePrompt.Flags.FFlagMockCartPricingResponseInStudio)
local buildProductPayloadFromInitiateArgs = require(PurchasePrompt.Utils.buildProductPayloadFromInitiateArgs)
local FFlagEnableFetchCartPricingDuringInExperience = require(PurchasePrompt.Parent.SharedFlags).FFlagEnableFetchCartPricingDuringInExperience
local FFlagAXFetchCartPricingDuringInExperienceExposure = require(PurchasePrompt.Parent.SharedFlags).FFlagAXFetchCartPricingDuringInExperienceExposure
local FStringAXFetchCartPricingDuringInExperienceLayerName = require(PurchasePrompt.Parent.SharedFlags).FStringAXFetchCartPricingDuringInExperienceLayerName
local GetFFlagEnableCreatorStorePurchasingCutover = require(PurchasePrompt.Flags.GetFFlagEnableCreatorStorePurchasingCutover)
local FFlagEnablePurchaseFlowUUIDMigration = require(PurchasePrompt.Flags.FFlagEnablePurchaseFlowUUIDMigration)
local getUnifiedPurchaseFlowEligibility = require(PurchasePrompt.Network.getUnifiedPurchaseFlowEligibility)
local FFlagFixPurchasingErrorCounter = require(PurchasePrompt.Flags.FFlagFixPurchasingErrorCounter)
local FFlagRefreshPriceOnRetryAfterUpsell = require(PurchasePrompt.Flags.FFlagRefreshPriceOnRetryAfterUpsell)
local u204 = game:DefineFastFlag("RefreshDevSubPriceOnRetryAfterUpsell2", false)
local FFlagRefreshLookPriceOnRetryAfterUpsell = require(PurchasePrompt.Flags.FFlagRefreshLookPriceOnRetryAfterUpsell)
local applyRefreshedPrice = if FFlagRefreshPriceOnRetryAfterUpsell then
    require(PurchasePrompt.Utils.applyRefreshedPrice)
else
    if not FFlagRefreshLookPriceOnRetryAfterUpsell then
        nil
    else
        require(PurchasePrompt.Utils.applyRefreshedPrice)
local FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow = require(PurchasePrompt.Parent.SharedFlags).FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow
local FFlagAddPurchaseOptionForProvidingBalance = require(PurchasePrompt.Parent.SharedFlags).FFlagAddPurchaseOptionForProvidingBalance
local FFlagLuaAppsEnablePromptVIPServerPurchase = require(PurchasePrompt.Parent.SharedFlags).FFlagLuaAppsEnablePromptVIPServerPurchase
local FFlagUnifiedPurchaseAddSkeleton = require(PurchasePrompt.Parent.SharedFlags).FFlagUnifiedPurchaseAddSkeleton
local FFlagAXMISWithBlackbird = SharedFlags.FFlagAXMISWithBlackbird
local FFlagEnableInExperiencePurchaseModalMetrics = require(PurchasePrompt.Flags.FFlagEnableInExperiencePurchaseModalMetrics)
local trackInExperiencePurchaseStart = require(PurchasePrompt.Utils.trackInExperiencePurchaseStart)
local AppContext = require(PurchasePrompt.Utils.AppContext)
local getRobloxSubscriptionProducts = require(Parent.RobloxSubscriptionPurchaseApp).Network.getRobloxSubscriptionProducts
local PurchaseFlowUUIDTelemetry = require(PurchasePrompt.Events.PurchaseFlowUUIDTelemetry)
local u262 = {Network, ExternalSettings}

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12)
    -- Line: 93
    -- upvalues: Thunk (val), u262 (val), Network (val), ExternalSettings (val), hasPendingRequest (val)
    -- upvalues: FFlagEnablePurchaseFlowUUIDMigration (val), HttpService (val), SetPurchaseFlowUUID (val)
    -- upvalues: LoggingProtocol (val), PurchaseFlowUUIDTelemetry (val), RequestAssetPurchase (val)
    -- upvalues: RequestGamepassPurchase (val), RequestProductPurchase (val), ProductTypeEnum (val)
    -- upvalues: RequestExperiencePurchase (val), RequestLookPurchase (val)
    -- upvalues: FFlagEnableUnifiedPurchaseFlowForDevSubs (val), RequestDeveloperSubscriptionPurchase (val)
    -- upvalues: FFlagAXMISWithBlackbird (val), RequestRobuxUpsellPurchase (val), RequestVIPServerPurchase (val)
    -- upvalues: ErrorOccurred (val), PurchaseError (val), FFlagLuaAppsEnablePromptVIPServerPurchase (val)
    -- upvalues: FFlagEnableInExperiencePurchaseModalMetrics (val), trackInExperiencePurchaseStart (val)
    -- upvalues: FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow (val)
    -- upvalues: FFlagAddPurchaseOptionForProvidingBalance (val), FFlagUnifiedPurchaseAddSkeleton (val)
    -- upvalues: SetIsUserEligibleForUnifiedPurchaseFlow (val), SetPromptState (val), PromptState (val)
    -- upvalues: FFlagRefreshPriceOnRetryAfterUpsell (val), FFlagEnableFetchCartPricingDuringInExperience (val)
    -- upvalues: fetchCartPricing (val), FFlagAXFetchCartPricingDuringInExperienceExposure (val)
    -- upvalues: IXPServiceWrapper (val), FStringAXFetchCartPricingDuringInExperienceLayerName (val)
    -- upvalues: FFlagMockCartPricingResponseInStudio (val), AppContext (val), fetchInGameItemCartPricing (val)
    -- upvalues: Promise (val), GetFFlagEnableCreatorStorePurchasingCutover (val), getProductInfo (val)
    -- upvalues: deprecated_GetProductInfo (val), Players (val), getIsAlreadyOwned (val), getBalanceInfo (val)
    -- upvalues: getUnifiedPurchaseFlowEligibility (val), getRobloxSubscriptionProducts (val), SetProductPayload (val)
    -- upvalues: buildProductPayloadFromInitiateArgs (val), FFlagRefreshLookPriceOnRetryAfterUpsell (val), u204 (val)
    -- upvalues: applyRefreshedPrice (val), resolvePromptState (val), FFlagFixPurchasingErrorCounter (val)
    return Thunk.new(
        script.Name,
        u262,
        function(a1_2, a2_2)
            -- Line: 107
            -- upvalues: Network (upval), ExternalSettings (upval), hasPendingRequest (upval), a12 (val)
            -- upvalues: FFlagEnablePurchaseFlowUUIDMigration (upval), HttpService (upval), SetPurchaseFlowUUID (upval)
            -- upvalues: LoggingProtocol (upval), PurchaseFlowUUIDTelemetry (upval), a2 (val)
            -- upvalues: RequestAssetPurchase (upval), a1 (val), a3 (val), a4 (val), a5 (val), a6 (val), a7 (val)
            -- upvalues: a8 (val), a9 (val), a10 (val), RequestGamepassPurchase (upval), RequestProductPurchase (upval)
            -- upvalues: ProductTypeEnum (upval), RequestExperiencePurchase (upval), RequestLookPurchase (upval)
            -- upvalues: FFlagEnableUnifiedPurchaseFlowForDevSubs (upval), RequestDeveloperSubscriptionPurchase (upval)
            -- upvalues: FFlagAXMISWithBlackbird (upval), RequestRobuxUpsellPurchase (upval)
            -- upvalues: RequestVIPServerPurchase (upval), ErrorOccurred (upval), PurchaseError (upval)
            -- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (upval)
            -- upvalues: FFlagEnableInExperiencePurchaseModalMetrics (upval), trackInExperiencePurchaseStart (upval)
            -- upvalues: FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow (upval)
            -- upvalues: FFlagAddPurchaseOptionForProvidingBalance (upval), FFlagUnifiedPurchaseAddSkeleton (upval)
            -- upvalues: a11 (val), SetIsUserEligibleForUnifiedPurchaseFlow (upval), SetPromptState (upval)
            -- upvalues: PromptState (upval), FFlagRefreshPriceOnRetryAfterUpsell (upval)
            -- upvalues: FFlagEnableFetchCartPricingDuringInExperience (upval), fetchCartPricing (upval)
            -- upvalues: FFlagAXFetchCartPricingDuringInExperienceExposure (upval), IXPServiceWrapper (upval)
            -- upvalues: FStringAXFetchCartPricingDuringInExperienceLayerName (upval)
            -- upvalues: FFlagMockCartPricingResponseInStudio (upval), AppContext (upval)
            -- upvalues: fetchInGameItemCartPricing (upval), Promise (upval)
            -- upvalues: GetFFlagEnableCreatorStorePurchasingCutover (upval), getProductInfo (upval)
            -- upvalues: deprecated_GetProductInfo (upval), Players (upval), getIsAlreadyOwned (upval)
            -- upvalues: getBalanceInfo (upval), getUnifiedPurchaseFlowEligibility (upval)
            -- upvalues: getRobloxSubscriptionProducts (upval), SetProductPayload (upval)
            -- upvalues: buildProductPayloadFromInitiateArgs (upval), FFlagRefreshLookPriceOnRetryAfterUpsell (upval)
            -- upvalues: u204 (upval), applyRefreshedPrice (upval), resolvePromptState (upval)
            -- upvalues: FFlagFixPurchasingErrorCounter (upval)
            local all, fetchProductInfo, productPayload, providedRobuxBalance, purchaseCallbacks, purchaseOptions,
                resolve, timedOptionDays, u184, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16
            local dispatch = 0

            while true do
                if dispatch < 49 then
                    if dispatch < 24 then
                        if dispatch < 12 then
                            if dispatch < 6 then
                                if dispatch < 3 then
                                    if dispatch < 1 then
                                        v10 = a2_2[Network]
                                        v14 = a2_2[ExternalSettings]
                                        dispatch = if not hasPendingRequest(a1_2:getState()) then 3 else 1
                                    else
                                        if not (dispatch < 2) then
                                            return nil
                                        end

                                        dispatch = if a12 then 3 else 2
                                    end
                                elseif dispatch < 4 then
                                    dispatch = if not FFlagEnablePurchaseFlowUUIDMigration then 5 else 4
                                elseif dispatch < 5 then
                                    v15 = HttpService:GenerateGUID(false)
                                    a1_2:dispatch((SetPurchaseFlowUUID(v15)))

                                    LoggingProtocol.default:logRobloxTelemetryCounter(
                                        PurchaseFlowUUIDTelemetry.InitiatePurchaseCounter,
                                        1,
                                        {method = "initiatePurchase"}
                                    )

                                    dispatch = 5
                                else
                                    dispatch = if a2 ~= Enum.InfoType.Asset then 7 else 6
                                end
                            elseif dispatch < 9 then
                                if dispatch < 7 then
                                    a1_2:dispatch((RequestAssetPurchase(a1, a3, a4, a5, a6, a7, a8, a9, a10)))

                                    dispatch = 24
                                elseif dispatch < 8 then
                                    dispatch = if a2 ~= Enum.InfoType.GamePass then 9 else 8
                                else
                                    a1_2:dispatch((RequestGamepassPurchase(a1, a5)))

                                    dispatch = 24
                                end
                            elseif dispatch < 10 then
                                dispatch = if a2 ~= Enum.InfoType.Product then 11 else 10
                            elseif dispatch < 11 then
                                a1_2:dispatch((RequestProductPurchase(a1, a3, a5)))

                                dispatch = 24
                            else
                                dispatch = if a2 ~= ProductTypeEnum.Experience then 13 else 12
                            end
                        elseif dispatch < 18 then
                            if dispatch < 15 then
                                if dispatch < 13 then
                                    a1_2:dispatch((RequestExperiencePurchase(a1)))

                                    dispatch = 24
                                elseif dispatch < 14 then
                                    dispatch = if a2 ~= ProductTypeEnum.Look then 15 else 14
                                else
                                    a1_2:dispatch((RequestLookPurchase(a1)))

                                    dispatch = 24
                                end
                            elseif dispatch < 16 then
                                dispatch = if not FFlagEnableUnifiedPurchaseFlowForDevSubs then 18 else 16
                            elseif dispatch < 17 then
                                dispatch = if a2 ~= ProductTypeEnum.DeveloperSubscription then 18 else 17
                            else
                                a1_2:dispatch((RequestDeveloperSubscriptionPurchase(a1, a10)))

                                dispatch = 24
                            end
                        elseif dispatch < 21 then
                            if dispatch < 19 then
                                dispatch = if not FFlagAXMISWithBlackbird then 21 else 19
                            elseif dispatch < 20 then
                                dispatch = if a2 ~= ProductTypeEnum.RobuxUpsell then 21 else 20
                            else
                                a1_2:dispatch((RequestRobuxUpsellPurchase()))

                                dispatch = 24
                            end
                        elseif dispatch < 22 then
                            dispatch = if a2 ~= ProductTypeEnum.VIPServer then 23 else 22
                        else
                            if not (dispatch < 23) then
                                assert(false, "Invalid product type")
                                return nil
                            end

                            a1_2:dispatch((RequestVIPServerPurchase()))

                            dispatch = 24
                        end
                    elseif dispatch < 36 then
                        if dispatch < 30 then
                            if dispatch < 27 then
                                if dispatch < 25 then
                                    dispatch = if not v14.getFlagOrder66() then 26 else 25
                                elseif dispatch < 26 then
                                    a1_2:dispatch((ErrorOccurred(PurchaseError.PurchaseDisabled)))
                                    return nil
                                else
                                    dispatch = if not FFlagLuaAppsEnablePromptVIPServerPurchase then 30 else 27
                                end
                            elseif dispatch < 28 then
                                dispatch = if a2 ~= ProductTypeEnum.VIPServer then 30 else 28
                            else
                                if not (dispatch < 29) then
                                    a1_2:dispatch((ErrorOccurred(PurchaseError.UnsupportedInStudio)))
                                    return nil
                                end

                                dispatch = if not v14.isStudio() then 30 else 29
                            end
                        elseif dispatch < 33 then
                            if dispatch < 31 then
                                dispatch = if not FFlagEnableInExperiencePurchaseModalMetrics then 33 else 31
                            elseif dispatch < 32 then
                                dispatch = if a12 then 33 else 32
                            else
                                trackInExperiencePurchaseStart(a1_2)

                                dispatch = 33
                            end
                        elseif dispatch < 34 then
                            v15 = nil
                            providedRobuxBalance = nil
                            v16 = nil
                            dispatch = if not FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow then
                                45
                            else
                                34
                        elseif dispatch < 35 then
                            purchaseOptions = a1_2:getState().purchaseOptions
                            dispatch = if purchaseOptions == nil then 37 else 35
                        else
                            dispatch = if purchaseOptions.shouldSkipOwnershipCheck ~= true then 37 else 36
                        end
                    elseif dispatch < 42 then
                        if dispatch < 39 then
                            if dispatch < 37 then
                                v15 = true
                                dispatch = 37
                            else
                                dispatch = if dispatch < 38 then
                                    if not FFlagAddPurchaseOptionForProvidingBalance then 41 else 38
                                else
                                    if purchaseOptions == nil then 41 else 39
                            end
                        elseif dispatch < 40 then
                            dispatch = if purchaseOptions.providedRobuxBalance == nil then 41 else 40
                        elseif dispatch < 41 then
                            providedRobuxBalance = purchaseOptions.providedRobuxBalance
                            dispatch = 41
                        else
                            dispatch = if not FFlagUnifiedPurchaseAddSkeleton then 45 else 42
                        end
                    elseif dispatch < 45 then
                        if dispatch < 43 then
                            dispatch = if purchaseOptions == nil then 45 else 43
                        elseif dispatch < 44 then
                            dispatch = if purchaseOptions.enablePreloadedPurchaseUI ~= true then 45 else 44
                        else
                            v16 = true
                            dispatch = 45
                        end
                    elseif dispatch < 47 then
                        if dispatch < 46 then
                            fetchProductInfo = nil
                            purchaseCallbacks = a1_2:getState().purchaseCallbacks
                            dispatch = if purchaseCallbacks == nil then 48 else 46
                        else
                            dispatch = if purchaseCallbacks.fetchProductInfo == nil then 48 else 47
                        end
                    elseif dispatch < 48 then
                        fetchProductInfo = purchaseCallbacks.fetchProductInfo
                        dispatch = 48
                    else
                        u184 = a11
                        dispatch = if not FFlagUnifiedPurchaseAddSkeleton then 51 else 49
                    end
                elseif dispatch < 74 then
                    if dispatch < 61 then
                        if dispatch < 55 then
                            if dispatch < 52 then
                                if dispatch < 50 then
                                    dispatch = if not v16 then 51 else 50
                                elseif dispatch < 51 then
                                    a1_2:dispatch((SetIsUserEligibleForUnifiedPurchaseFlow(true)))
                                    a1_2:dispatch((SetPromptState(PromptState.InitializingPurchase)))

                                    dispatch = 51
                                else
                                    v1 = nil
                                    dispatch = if not FFlagRefreshPriceOnRetryAfterUpsell then 57 else 52
                                end
                            elseif dispatch < 53 then
                                dispatch = if not a12 then 57 else 53
                            elseif dispatch < 54 then
                                productPayload = a1_2:getState().productPayload
                                v3 = {collectibleItemId = a7, collectibleItemInstanceId = a8}
                                dispatch = if not productPayload then 55 else 54
                            else
                                timedOptionDays = productPayload.timedOptionDays
                                dispatch = 56
                            end
                        elseif dispatch < 58 then
                            if dispatch < 56 then
                                timedOptionDays = nil
                                dispatch = 56
                            elseif dispatch < 57 then
                                v3.timedOptionDays = timedOptionDays
                                v1 = v3
                                dispatch = 57
                            else
                                dispatch = if not FFlagEnableFetchCartPricingDuringInExperience then 61 else 58
                            end
                        elseif dispatch < 59 then
                            dispatch = if not a1_2:getState().purchaseOptions.shouldFetchCartPricing then
                                60
                            else
                                59
                        else
                            v2 = if dispatch < 60 then a1_2:dispatch((fetchCartPricing())) else nil
                            dispatch = 62
                        end
                    elseif dispatch < 67 then
                        if dispatch < 64 then
                            if dispatch < 62 then
                                v2 = a1_2:dispatch((fetchCartPricing()))
                                dispatch = 62
                            else
                                dispatch = if dispatch < 63 then
                                    if not FFlagAXFetchCartPricingDuringInExperienceExposure then 67 else 63
                                else
                                    if a2 ~= Enum.InfoType.Asset then 67 else 64
                            end
                        elseif dispatch < 65 then
                            dispatch = if a1_2:getState().purchaseOptions.shouldFetchCartPricing then
                                67
                            else
                                65
                        elseif dispatch < 66 then
                            dispatch = if a12 then 67 else 66
                        else
                            IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringAXFetchCartPricingDuringInExperienceLayerName)

                            dispatch = 67
                        end
                    elseif dispatch < 70 then
                        dispatch = if dispatch < 68 then
                            if not FFlagEnableFetchCartPricingDuringInExperience then 72 else 68
                        else
                            if dispatch < 69 then
                                if a2 ~= Enum.InfoType.Asset then 72 else 69
                            else
                                if a1_2:getState().purchaseOptions.shouldFetchCartPricing then 72 else 70
                    elseif dispatch < 72 then
                        if dispatch < 71 then
                            dispatch = if a12 then 72 else 71
                        else
                            function v3(a1) -- Line: 255; upvalues: a1_2 (val), fetchCartPricing (upval)
                                return a1_2:dispatch((fetchCartPricing(nil, a1)))
                            end

                            dispatch = 73
                        end
                    elseif dispatch < 73 then
                        v3 = nil
                        dispatch = 73
                    else
                        dispatch = if not FFlagMockCartPricingResponseInStudio then 75 else 74
                    end
                elseif dispatch < 86 then
                    if dispatch < 80 then
                        if dispatch < 77 then
                            if dispatch < 75 then
                                v4 = v14.isStudio()
                                dispatch = if v4 then 78 else 75
                            elseif dispatch < 76 then
                                dispatch = if AppContext.get()
                                    == AppContext.Enum.IN_EXPERIENCE then
                                    77
                                else
                                    76
                            else
                                v4 = false
                                dispatch = 78
                            end
                        elseif dispatch < 78 then
                            v4 = true
                            dispatch = 78
                        else
                            dispatch = if dispatch < 79 then
                                if a2 == Enum.InfoType.GamePass then 80 else 79
                            else
                                if a2 ~= Enum.InfoType.Product then 82 else 80
                        end
                    elseif dispatch < 83 then
                        if dispatch < 81 then
                            dispatch = if not v4 then 82 else 81
                        else
                            v5 = if dispatch < 82 then a1_2:dispatch((fetchInGameItemCartPricing())) else nil
                            dispatch = 83
                        end
                    elseif dispatch < 84 then
                        all = Promise.all
                        v6 = {}
                        dispatch = if not GetFFlagEnableCreatorStorePurchasingCutover() then 94 else 84
                    else
                        dispatch = if dispatch < 85 then
                            if fetchProductInfo == nil then 87 else 85
                        else
                            if a12 then 87 else 86
                    end
                elseif dispatch < 92 then
                    if dispatch < 89 then
                        if dispatch < 87 then
                            v7 = fetchProductInfo()
                            dispatch = 95
                        elseif dispatch < 88 then
                            v7 = getProductInfo
                            v9 = a1
                            v11 = a2
                            dispatch = if not FFlagRefreshPriceOnRetryAfterUpsell then 89 else 88
                        else
                            v12 = v1
                            dispatch = 90
                        end
                    elseif dispatch < 90 then
                        v12 = nil
                        dispatch = 90
                    elseif dispatch < 91 then
                        dispatch = if not FFlagEnableFetchCartPricingDuringInExperience then 92 else 91
                    else
                        v13 = v3
                        dispatch = 93
                    end
                elseif dispatch < 95 then
                    if dispatch < 93 then
                        v13 = nil
                        dispatch = 93
                    else
                        v7 = if dispatch < 94 then
                            v7(v10, v9, v11, u184, v12, v13)
                        else
                            deprecated_GetProductInfo(v10, a1, a2)
                        dispatch = 95
                    end
                elseif not (dispatch < 97) then
                    if not (dispatch < 98) then
                        v8.isPremium = v9
                        v6.accountInfo = resolve(v8)
                        v6.alreadyOwned = getIsAlreadyOwned(v10, a1, a2, v15)
                        v6.balanceInfo = getBalanceInfo(v10, v14, false, true, providedRobuxBalance)
                        v6.isUserEligibleForUnifiedPurchaseFlow = getUnifiedPurchaseFlowEligibility(v10, a2)
                        v6.robloxSubscriptionProducts = getRobloxSubscriptionProducts():catch(function() -- Line: 298
                            return nil
                        end)
                        v6.cartPricingResponse = v2
                        v6.inGameItemCartPricingResponse = v5

                        return ((all(v6)):andThen(function(a1_3)
                            -- Line: 307
                            -- upvalues: FFlagEnableUnifiedPurchaseFlowForDevSubs (upval), ProductTypeEnum (upval)
                            -- upvalues: a1_2 (val), SetProductPayload (upval), a1 (upval)
                            -- upvalues: buildProductPayloadFromInitiateArgs (upval), a2 (upval), a3 (upval), a4 (upval)
                            -- upvalues: a5 (upval), a6 (upval), a7 (upval), a8 (upval), a9 (upval), a10 (upval)
                            -- upvalues: u184 (val), FFlagRefreshPriceOnRetryAfterUpsell (upval)
                            -- upvalues: FFlagRefreshLookPriceOnRetryAfterUpsell (upval), a12 (upval), u204 (upval)
                            -- upvalues: applyRefreshedPrice (upval), resolvePromptState (upval)
                            local refreshedExpectedPrice, v1

                            if FFlagEnableUnifiedPurchaseFlowForDevSubs
                                and a1_3.productInfo.ProductType
                                    == ProductTypeEnum.DeveloperSubscription then
                                if a1_2:getState().productPayload == nil
                                    or a1_2:getState().productPayload.kind == nil then
                                    local v2 = SetProductPayload
                                    local v3 = {
                                        subscriptionId = a1,
                                        kind = ProductTypeEnum.DeveloperSubscription,
                                        expectedPrice = a1_3.productInfo.PriceInRobux,
                                        iconImageAssetId = a1_3.productInfo.IconImageAssetId,
                                    }
                                    local v4 = false

                                    if a1_3.productInfo.PriceInRobux ~= nil then
                                        v4 = 0 < a1_3.productInfo.PriceInRobux
                                    end

                                    v3.isSubscriptionInRobux = v4
                                    v2 = v2(v3)

                                    a1_2:dispatch(v2)
                                end
                            end

                            local productPayload = a1_2:getState().productPayload

                            if not productPayload or not productPayload.kind then
                                v1 = buildProductPayloadFromInitiateArgs(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, u184)

                                if v1 then
                                    a1_2:dispatch((SetProductPayload(v1)))
                                end
                            end

                            v1 = a10

                            if FFlagRefreshPriceOnRetryAfterUpsell then
                                if a12 then
                                    refreshedExpectedPrice = a1_3.productInfo.refreshedExpectedPrice

                                    if u204
                                        and FFlagEnableUnifiedPurchaseFlowForDevSubs
                                        and a1_3.productInfo.ProductType
                                            == ProductTypeEnum.DeveloperSubscription then
                                        refreshedExpectedPrice = a1_3.productInfo.PriceInRobux
                                    end

                                    if refreshedExpectedPrice ~= nil then
                                        v1 = refreshedExpectedPrice
                                        applyRefreshedPrice(a1_2, refreshedExpectedPrice)
                                    end
                                end
                            elseif FFlagRefreshLookPriceOnRetryAfterUpsell and a12 then
                                refreshedExpectedPrice = a1_3.productInfo.refreshedExpectedPrice

                                if u204
                                    and FFlagEnableUnifiedPurchaseFlowForDevSubs
                                    and a1_3.productInfo.ProductType
                                        == ProductTypeEnum.DeveloperSubscription then
                                    refreshedExpectedPrice = a1_3.productInfo.PriceInRobux
                                end

                                if refreshedExpectedPrice ~= nil then
                                    v1 = refreshedExpectedPrice
                                    applyRefreshedPrice(a1_2, refreshedExpectedPrice)
                                end
                            end

                            a1_2:dispatch((resolvePromptState(a1_3.productInfo, a1_3.accountInfo, a1_3.balanceInfo, a1_3.alreadyOwned, a4, v1, a1_3.isUserEligibleForUnifiedPurchaseFlow, a1_3.robloxSubscriptionProducts)))
                        end)):catch(function(a1)
                            -- Line: 378
                            -- upvalues: FFlagFixPurchasingErrorCounter (upval), PurchaseError (upval), a1_2 (val)
                            -- upvalues: ErrorOccurred (upval)
                            if not FFlagFixPurchasingErrorCounter or PurchaseError.isMember(a1) then
                                a1_2:dispatch((ErrorOccurred(a1)))
                                return
                            end

                            a1_2:dispatch((ErrorOccurred(PurchaseError.UnknownFailure)))
                        end)
                    end

                    v9 = true
                    dispatch = 98
                elseif dispatch < 96 then
                    v6.productInfo = v7
                    resolve = Promise.resolve
                    v8 = {}
                    dispatch = if Players.LocalPlayer.MembershipType
                        == Enum.MembershipType.Premium then
                        97
                    else
                        96
                else
                    v9 = false
                    dispatch = 98
                end
            end
        end
    )
end