-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.ProductPurchase.ProductPurchaseContainer
-- Decompile time: 259.11 ms

local GuiService = game:GetService("GuiService")
local ContextActionService = game:GetService("ContextActionService")
local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local PurchasePromptDeps = require(Parent.PurchasePromptDeps)
local Roact = PurchasePromptDeps.Roact
local React = require(Parent.React)
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local CachedPolicyService = require(Parent.CachedPolicyService)
local RobloxTranslator = require(Parent.RobloxTranslator)
local UIBlox = PurchasePromptDeps.UIBlox
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Images = UIBlox.App.ImageSet.Images
local IAPExperience = require(Parent.IAPExperience)
local ProductPurchase = IAPExperience.ProductPurchase
local ProductPurchaseRobuxUpsell = IAPExperience.ProductPurchaseRobuxUpsell
local LeaveRobloxAlert = IAPExperience.LeaveRobloxAlert
local Animator = IAPExperience.Animator
local UnifiedProductPurchaseModal = IAPExperience.UnifiedProductPurchaseModal
local UnifiedProductPurchaseModalV2 = IAPExperience.UnifiedProductPurchaseModalV2
local RobloxSubscriptionPurchaseApp = require(Parent.RobloxSubscriptionPurchaseApp)
local getBlackbirdUpsellBannerProductInfo = require(PurchasePrompt.Utils.getBlackbirdUpsellBannerProductInfo)
local RobloxSubscriptionFlowCompleteReason = RobloxSubscriptionPurchaseApp.RobloxSubscriptionFlowCompleteReason
local SurfaceName = RobloxSubscriptionPurchaseApp.SurfaceName
local SurfaceContext = RobloxSubscriptionPurchaseApp.SurfaceContext
local PurchaseClientSessionIdType = RobloxSubscriptionPurchaseApp.PurchaseClientSessionIdType
local SetWindowState = require(PurchasePrompt.Actions.SetWindowState)
local PurchaseFlow = require(PurchasePrompt.Enums.PurchaseFlow)
local RequestType = require(PurchasePrompt.Enums.RequestType)
local PromptState = require(PurchasePrompt.Enums.PromptState)
local WindowState = require(PurchasePrompt.Enums.WindowState)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local hideWindow = require(PurchasePrompt.Thunks.hideWindow)
local retryPurchaseAfterUpsell = require(PurchasePrompt.Thunks.retryPurchaseAfterUpsell)
local completeRequest = require(PurchasePrompt.Thunks.completeRequest)
local purchaseItem = require(PurchasePrompt.Thunks.purchaseItem)
local completePurchase = require(PurchasePrompt.Thunks.completePurchase)
local launchRobuxUpsell = require(PurchasePrompt.Thunks.launchRobuxUpsell)
local openSecuritySettings = require(PurchasePrompt.Thunks.openSecuritySettings)
local isMockingPurchases = require(PurchasePrompt.Utils.isMockingPurchases)
local connectToStore = require(PurchasePrompt.connectToStore)
local sendEvent = require(PurchasePrompt.Thunks.sendEvent)
local PublishAssetAnalytics = require(PurchasePrompt.Utils.PublishAssetAnalytics)
local ExternalEventConnection = require(PurchasePrompt.Components.Connection.ExternalEventConnection)
local LocalizationService = require(PurchasePrompt.Localization.LocalizationService)
local isGenericChallengeResponse = require(PurchasePrompt.Utils.isGenericChallengeResponse)
local SelectedRobuxPackage = require(PurchasePrompt.Utils.SelectedRobuxPackage)
local ProductPurchaseSurface = require(Parent.PurchasePromptLite).Enums.ProductPurchaseSurface
local logUnifiedPurchaseTelemetryCounter = require(PurchasePrompt.Utils.logUnifiedPurchaseTelemetryCounter)
local emitPerformanceMetrics = require(PurchasePrompt.Utils.emitPerformanceMetrics)
local initiateUserPurchaseSettingsPrecheck = require(PurchasePrompt.Thunks.initiateUserPurchaseSettingsPrecheck)
local VerifiedParentalConsentDialog = (require(Parent.VerifiedParentalConsentDialog)).VerifiedParentalConsentDialog
local VPCModalType = require(PurchasePrompt.Enums.VPCModalType)
local Animator_2 = require(script.Parent.Animator)
local SharedFlags = require(Parent.SharedFlags)
local FFlagAddCursorProviderToPurchasePromptApp = SharedFlags.FFlagAddCursorProviderToPurchasePromptApp
local getUnifiedPurchaseModalType = require(PurchasePrompt.Utils.getUnifiedPurchaseModalType)
local selectProductPrice = require(PurchasePrompt.Selectors.selectProductPrice)
local selectPrice = require(PurchasePrompt.Selectors.selectPrice)
local SetPromptState = require(PurchasePrompt.Actions.SetPromptState)
local FFlagAddSurfaceAndProductTypeToPromptCounter = require(PurchasePrompt.Flags.FFlagAddSurfaceAndProductTypeToPromptCounter)
local HttpService = game:GetService("HttpService")
local SetPurchaseFlowUUID = require(PurchasePrompt.Actions.SetPurchaseFlowUUID)
local SetPostPurchaseActions = require(PurchasePrompt.Actions.SetPostPurchaseActions)
local sendUnifiedPurchaseEventLog = require(PurchasePrompt.Utils.sendUnifiedPurchaseEventLog)
local UnifiedPurchaseEventNameEnum = require(PurchasePrompt.Enums.UnifiedPurchaseEventNameEnum)
local Constants = require(PurchasePrompt.Misc.Constants)
local FFlagEnablePurchaseFlowUUIDMigration = require(PurchasePrompt.Flags.FFlagEnablePurchaseFlowUUIDMigration)
local ExperienceService = require(Parent.ExperienceService).ExperienceService
local LoggingProtocol = require(Parent.LoggingProtocol)
local PurchaseFlowUUIDTelemetry = require(PurchasePrompt.Events.PurchaseFlowUUIDTelemetry)
local UnifiedPurchaseTelemetry = require(PurchasePrompt.Events.UnifiedPurchaseTelemetry)
local AppContext = require(PurchasePrompt.Utils.AppContext)
local fetchCartPricing = require(PurchasePrompt.Thunks.fetchCartPricing)
local fetchInGameItemCartPricing = require(PurchasePrompt.Thunks.fetchInGameItemCartPricing)
local selectCartPricingResponse = require(PurchasePrompt.Selectors.selectCartPricingResponse)
local selectIsCartPricingFetching = require(PurchasePrompt.Selectors.selectIsCartPricingFetching)
local FFlagPurchasePromptUnifiedEventsUseOfferAdjustedPrice = SharedFlags.FFlagPurchasePromptUnifiedEventsUseOfferAdjustedPrice
local FFlagPurchasePromptGamePausedOnlyHideShownWindow = require(PurchasePrompt.Flags.FFlagPurchasePromptGamePausedOnlyHideShownWindow)
local deriveCartPricingView = IAPExperience.deriveCartPricingView
local DesktopUpsellExperiment = IAPExperience.Utility.DesktopUpsellExperiment
local ProductPurchaseModal = IAPExperience.ProductPurchaseModal
local RobuxUpsellModal = IAPExperience.RobuxUpsellModal
local RobuxUpsellModalTooExpensiveFallback = IAPExperience.RobuxUpsellModalTooExpensiveFallback
local shouldShowBlackbirdUpsell = require(PurchasePrompt.Utils.shouldShowBlackbirdUpsell)
local v1 = Roact.Component:extend(script.Name)
local ProductPurchasePrompt = require(script.Parent.ProductPurchasePrompt)
local VIPServerPostPurchaseContainer = require(PurchasePrompt.Components.VIPServerPostPurchase.VIPServerPostPurchaseContainer)
local GetFFlagOpenVngTosForVngRobuxUpsell = (require(Parent.SharedFlags)).GetFFlagOpenVngTosForVngRobuxUpsell
local getAppFeaturePolicies = (require(Parent.UniversalAppPolicy)).getAppFeaturePolicies
local UnifiedPurchaseModalTypeEnum = IAPExperience.Enums.UnifiedPurchaseModalTypeEnum
local FFlagUnifiedPurchaseFlowMarketplaceUIImprovements = require(Parent.SharedFlags).FFlagUnifiedPurchaseFlowMarketplaceUIImprovements
local FFlagAddPerformanceMetricsToUnifiedPurchaseModal = require(Parent.SharedFlags).FFlagAddPerformanceMetricsToUnifiedPurchaseModal
local FFlagEnableUnifiedPurchaseFlowForDevSubs = require(Parent.SharedFlags).FFlagEnableUnifiedPurchaseFlowForDevSubs
local FFlagAddCenterDialogForUnifiedPurchaseModal = require(Parent.SharedFlags).FFlagAddCenterDialogForUnifiedPurchaseModal
local FFlagUnifiedPurchaseAddSkeleton = require(Parent.SharedFlags).FFlagUnifiedPurchaseAddSkeleton
local FFlagEnableSubscriptionUpsellUnifiedPurchaseEventTelemetry = require(Parent.SharedFlags).FFlagEnableSubscriptionUpsellUnifiedPurchaseEventTelemetry
local u343 = game:DefineFastFlag("RemoveDelayedInputForUnifiedPurchaseModal", true)
local u349 = game:DefineFastFlag("PurchasePromptFixDidMountSetShown", false)
local FFlagPurchasePromptSubtitleForTimedOptions = require(Parent.SharedFlags).FFlagPurchasePromptSubtitleForTimedOptions
local FFlagPurchaseModalTimedOptionExtension = require(Parent.SharedFlags).FFlagPurchaseModalTimedOptionExtension
local FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal = require(Parent.SharedFlags).FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal
local FFlagEnableBlackbirdUpsellImpressionGating = require(Parent.SharedFlags).FFlagEnableBlackbirdUpsellImpressionGating
local BlackbirdUpsellImpressionTracker = require(PurchasePrompt.Utils.BlackbirdUpsellImpressionTracker)
local FFlagBlackbirdUpsellGateResaleAndTimedOption = require(PurchasePrompt.Flags.FFlagBlackbirdUpsellGateResaleAndTimedOption)
local FFlagSetMenuOnPurchasePrompt = require(PurchasePrompt.Flags.FFlagSetMenuOnPurchasePrompt)
local FFlagSkipBuyDelayForExperienceShop = require(PurchasePrompt.Flags.FFlagSkipBuyDelayForExperienceShop)
local FFlagPurchasePromptIgnoreConfirmWhilePurchaseInProgress = require(PurchasePrompt.Flags.FFlagPurchasePromptIgnoreConfirmWhilePurchaseInProgress)
local FFlagLuaAppsEnablePromptVIPServerPurchase = require(Parent.SharedFlags).FFlagLuaAppsEnablePromptVIPServerPurchase
local FFlagVIPServerPlusUpsellUsePrivateServerUpsellSurface = require(PurchasePrompt.Flags.FFlagVIPServerPlusUpsellUsePrivateServerUpsellSurface)

local function isRelevantRequestType(a1, a2, a3)
    -- Line: 175
    -- upvalues: FFlagUnifiedPurchaseAddSkeleton (val), PromptState (val), PurchaseFlow (val), RequestType (val)
    -- upvalues: FFlagEnableUnifiedPurchaseFlowForDevSubs (val), FFlagLuaAppsEnablePromptVIPServerPurchase (val)
    if FFlagUnifiedPurchaseAddSkeleton
        and a3 == PromptState.InitializingPurchase
        and a2 == PurchaseFlow.RobuxUpsellV2 then
        return true
    end

    if a2 ~= PurchaseFlow.RobuxUpsellV2 and a2 ~= PurchaseFlow.LargeRobuxUpsell then
        local v1 = true

        if a1 ~= RequestType.Asset then
            v1 = true

            if a1 ~= RequestType.Bundle then
                v1 = true

                if a1 ~= RequestType.GamePass then
                    v1 = true

                    if a1 ~= RequestType.Product then
                        v1 = true

                        if a1 ~= RequestType.AvatarCreationFee then
                            v1 = true

                            if a1 ~= RequestType.Experience then
                                v1 = true

                                if a1 ~= RequestType.Look then
                                    if not FFlagEnableUnifiedPurchaseFlowForDevSubs then
                                        v1 = FFlagLuaAppsEnablePromptVIPServerPurchase
                                            and a1 == RequestType.VIPServer
                                    else
                                        v1 = true

                                        if a1 ~= RequestType.DeveloperSubscription then
                                            v1 = FFlagLuaAppsEnablePromptVIPServerPurchase
                                                and a1 == RequestType.VIPServer
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end

        return v1
    end

    return false
end

local function isShowingVIPServerPostPurchase(a1) -- Line: 199; upvalues: PromptState (val), RequestType (val)
    local v1 = false

    if a1.promptState == PromptState.PurchaseComplete then
        v1 = a1.requestType == RequestType.VIPServer
    end

    return v1
end

local function getIsFiatProduct(a1, a2, a3)
    -- Line: 203
    -- upvalues: FFlagEnableUnifiedPurchaseFlowForDevSubs (val), RequestType (val)
    -- types: a3: number
    if FFlagEnableUnifiedPurchaseFlowForDevSubs and a1 == RequestType.DeveloperSubscription then
        local v1 = false

        if a2.displayPrice ~= nil then
            v1 = a3 == 0
        end

        return v1
    end

    return false
end

local function promptStateToViewName(a1) -- Line: 211; upvalues: PromptState (val)
    local v1 = {
        [PromptState.RobuxUpsell] = "PurchaseModal",
        [PromptState.UpsellInProgress] = "RobuxPurchasePending",
    }
    return v1[a1]
end

function v1.init(a1)
    -- Line: 219
    -- upvalues: HttpService (val), FFlagEnablePurchaseFlowUUIDMigration (val), LoggingProtocol (val)
    -- upvalues: PurchaseFlowUUIDTelemetry (val), CachedPolicyService (val), PromptState (val)
    -- upvalues: FFlagPurchasePromptUnifiedEventsUseOfferAdjustedPrice (val), sendUnifiedPurchaseEventLog (val)
    -- upvalues: u343 (val), FFlagSkipBuyDelayForExperienceShop (val), AppContext (val), Players (val)
    -- upvalues: isRelevantRequestType (val), FFlagPurchasePromptIgnoreConfirmWhilePurchaseInProgress (val)
    -- upvalues: logUnifiedPurchaseTelemetryCounter (val), UnifiedPurchaseTelemetry (val)
    -- upvalues: UnifiedPurchaseEventNameEnum (val), PurchaseError (val), isGenericChallengeResponse (val)
    -- upvalues: RequestType (val), PublishAssetAnalytics (val), ExperienceService (val), WindowState (val)
    -- upvalues: ContextActionService (val), FFlagLuaAppsEnablePromptVIPServerPurchase (val), VPCModalType (val)
    -- upvalues: FFlagAddPerformanceMetricsToUnifiedPurchaseModal (val), emitPerformanceMetrics (val), Constants (val)
    a1.state = {
        isLuobu = false,
        screenSize = Vector2.new(0, 0),
        analyticId = HttpService:GenerateGUID(false),
    }

    if not FFlagEnablePurchaseFlowUUIDMigration then
        a1.props.setPurchaseFlowUUID(HttpService:GenerateGUID(false))

        LoggingProtocol.default:logRobloxTelemetryCounter(
            PurchaseFlowUUIDTelemetry.ProductPurchaseContainerMigrationCounter,
            1,
            {method = "ProductPurchaseContainerInit"}
        )
    end

    coroutine.wrap(function() -- Line: 238; upvalues: CachedPolicyService (upval), a1 (val)
        if CachedPolicyService:IsSubjectToChinaPolicies() then
            a1:setState({isLuobu = true})
        end
    end)()

    function a1.emitPurchaseFlowEvent(a1_2, a2)
        -- Line: 249
        -- upvalues: a1 (val), PromptState (upval), HttpService (upval)
        local promptState = a1.props.promptState
        local v1 = {
            [PromptState.RobuxUpsell] = "PurchaseModal",
            [PromptState.UpsellInProgress] = "RobuxPurchasePending",
        }
        local v2 = v1[promptState]

        if not v2 then
            return
        end

        a1.props.onAnalyticEvent(
            "UserPurchaseFlow",
            {
                purchase_flow = "InGameRobuxUpsell",
                purchase_flow_uuid = a1.props.purchaseFlowUUID,
                view_name = v2,
                purchase_event_type = a1_2,
                input_type = a2,
                event_metadata = HttpService:JSONEncode({
                    universe_id = tostring(game.GameId),
                    item_product_id = tostring(a1.props.productInfo.productId),
                    item_name = a1.props.productInfo.name,
                    price = tostring(a1.props.productInfo.price),
                    user_balance = tostring(a1.props.accountInfo.balance) or nil,
                    package_robux_amount = tostring(a1.props.robuxPurchaseAmount) or nil,
                }),
            }
        )
    end

    function a1.emitUnifiedProductPurchaseFlowEvent(a1_2)
        -- Line: 273
        -- upvalues: a1 (val), FFlagPurchasePromptUnifiedEventsUseOfferAdjustedPrice (upval)
        -- upvalues: sendUnifiedPurchaseEventLog (upval)
        local purchaseAnalyticsMetadata = a1.props.purchaseAnalyticsMetadata or {}
        local productPrice = if not FFlagPurchasePromptUnifiedEventsUseOfferAdjustedPrice then
            purchaseAnalyticsMetadata.price
        else
            if a1.props.productPrice == nil then
                purchaseAnalyticsMetadata.price
            else
                a1.props.productPrice
        local v1 = {
            event_name = a1_2,
            purchase_flow_uuid = purchaseAnalyticsMetadata.purchaseFlowUUID,
            product_id = purchaseAnalyticsMetadata.productId,
            product_type = purchaseAnalyticsMetadata.productType,
            product_target_id = purchaseAnalyticsMetadata.productTargetId,
            robux_price = productPrice,
            surface = purchaseAnalyticsMetadata.surface,
            user_roblox_balance = purchaseAnalyticsMetadata.userRobuxBalance,
            salelocation_universeid = purchaseAnalyticsMetadata.saleLocationUniverseId,
            product_universeid = purchaseAnalyticsMetadata.productUniverseId,
        }

        sendUnifiedPurchaseEventLog(v1)
    end

    function a1.changeScreenSize(a1_2) -- Line: 298; upvalues: a1 (val)
        if a1.state.screenSize ~= a1_2.AbsoluteSize then
            a1:setState({screenSize = a1_2.AbsoluteSize})
        end
    end

    function a1.isFromShopSkip() -- Line: 306; upvalues: a1 (val)
        local v1 = false

        if a1.props.productPayload ~= nil then
            v1 = a1.props.productPayload.isFromInExperienceShop == true
        end

        return v1
    end

    function a1.hasDelayedInput()
        -- Line: 310
        -- upvalues: u343 (upval), a1 (val), PromptState (upval), FFlagSkipBuyDelayForExperienceShop (upval)
        local promptState, v1

        if u343 then
            promptState = a1.props.promptState

            if promptState == PromptState.PromptPurchase and a1.buyButtonUsesFoundationInputDelay then
                if FFlagSkipBuyDelayForExperienceShop and a1.isFromShopSkip() then
                    if u343 then
                        if FFlagSkipBuyDelayForExperienceShop and a1.isFromShopSkip() then
                            if promptState ~= PromptState.RobuxUpsell
                                and promptState ~= PromptState.UpsellInProgress then
                                v1 = true

                                if promptState ~= PromptState.PurchaseInProgress then
                                    v1 = true

                                    if promptState ~= PromptState.RobuxUpsell then
                                        v1 = promptState == PromptState.UpsellInProgress
                                    end
                                end

                                return v1
                            end

                            return false
                        end

                        v1 = true

                        if promptState ~= PromptState.PurchaseInProgress then
                            v1 = true

                            if promptState ~= PromptState.RobuxUpsell then
                                v1 = promptState == PromptState.UpsellInProgress
                            end
                        end

                        return v1
                    end

                    if FFlagSkipBuyDelayForExperienceShop and a1.isFromShopSkip() then
                        if promptState ~= PromptState.PromptPurchase
                            and promptState ~= PromptState.RobuxUpsell
                            and promptState ~= PromptState.UpsellInProgress then
                            v1 = true

                            if promptState ~= PromptState.PromptPurchase then
                                v1 = true

                                if promptState ~= PromptState.PurchaseInProgress then
                                    v1 = true

                                    if promptState ~= PromptState.RobuxUpsell then
                                        v1 = promptState == PromptState.UpsellInProgress
                                    end
                                end
                            end

                            return v1
                        end

                        return false
                    end

                    v1 = true

                    if promptState ~= PromptState.PromptPurchase then
                        v1 = true

                        if promptState ~= PromptState.PurchaseInProgress then
                            v1 = true

                            if promptState ~= PromptState.RobuxUpsell then
                                v1 = promptState == PromptState.UpsellInProgress
                            end
                        end
                    end

                    return v1
                end

                return true
            end

            if u343 then
                if FFlagSkipBuyDelayForExperienceShop and a1.isFromShopSkip() then
                    if promptState ~= PromptState.RobuxUpsell
                        and promptState ~= PromptState.UpsellInProgress then
                        v1 = true

                        if promptState ~= PromptState.PurchaseInProgress then
                            v1 = true

                            if promptState ~= PromptState.RobuxUpsell then
                                v1 = promptState == PromptState.UpsellInProgress
                            end
                        end

                        return v1
                    end

                    return false
                end

                v1 = true

                if promptState ~= PromptState.PurchaseInProgress then
                    v1 = true

                    if promptState ~= PromptState.RobuxUpsell then
                        v1 = promptState == PromptState.UpsellInProgress
                    end
                end

                return v1
            end

            if FFlagSkipBuyDelayForExperienceShop and a1.isFromShopSkip() then
                if promptState ~= PromptState.PromptPurchase
                    and promptState ~= PromptState.RobuxUpsell
                    and promptState ~= PromptState.UpsellInProgress then
                    v1 = true

                    if promptState ~= PromptState.PromptPurchase then
                        v1 = true

                        if promptState ~= PromptState.PurchaseInProgress then
                            v1 = true

                            if promptState ~= PromptState.RobuxUpsell then
                                v1 = promptState == PromptState.UpsellInProgress
                            end
                        end
                    end

                    return v1
                end

                return false
            end

            v1 = true

            if promptState ~= PromptState.PromptPurchase then
                v1 = true

                if promptState ~= PromptState.PurchaseInProgress then
                    v1 = true

                    if promptState ~= PromptState.RobuxUpsell then
                        v1 = promptState == PromptState.UpsellInProgress
                    end
                end
            end

            return v1
        end

        if a1.props.isTestPurchase then
            return false
        end

        promptState = a1.props.promptState

        if promptState == PromptState.PromptPurchase and a1.buyButtonUsesFoundationInputDelay then
            if FFlagSkipBuyDelayForExperienceShop and a1.isFromShopSkip() then
                if u343 then
                    if FFlagSkipBuyDelayForExperienceShop and a1.isFromShopSkip() then
                        if promptState ~= PromptState.RobuxUpsell
                            and promptState ~= PromptState.UpsellInProgress then
                            v1 = true

                            if promptState ~= PromptState.PurchaseInProgress then
                                v1 = true

                                if promptState ~= PromptState.RobuxUpsell then
                                    v1 = promptState == PromptState.UpsellInProgress
                                end
                            end

                            return v1
                        end

                        return false
                    end

                    v1 = true

                    if promptState ~= PromptState.PurchaseInProgress then
                        v1 = true

                        if promptState ~= PromptState.RobuxUpsell then
                            v1 = promptState == PromptState.UpsellInProgress
                        end
                    end

                    return v1
                end

                if FFlagSkipBuyDelayForExperienceShop and a1.isFromShopSkip() then
                    if promptState ~= PromptState.PromptPurchase
                        and promptState ~= PromptState.RobuxUpsell
                        and promptState ~= PromptState.UpsellInProgress then
                        v1 = true

                        if promptState ~= PromptState.PromptPurchase then
                            v1 = true

                            if promptState ~= PromptState.PurchaseInProgress then
                                v1 = true

                                if promptState ~= PromptState.RobuxUpsell then
                                    v1 = promptState == PromptState.UpsellInProgress
                                end
                            end
                        end

                        return v1
                    end

                    return false
                end

                v1 = true

                if promptState ~= PromptState.PromptPurchase then
                    v1 = true

                    if promptState ~= PromptState.PurchaseInProgress then
                        v1 = true

                        if promptState ~= PromptState.RobuxUpsell then
                            v1 = promptState == PromptState.UpsellInProgress
                        end
                    end
                end

                return v1
            end

            return true
        end

        if u343 then
            if FFlagSkipBuyDelayForExperienceShop and a1.isFromShopSkip() then
                if promptState ~= PromptState.RobuxUpsell
                    and promptState ~= PromptState.UpsellInProgress then
                    v1 = true

                    if promptState ~= PromptState.PurchaseInProgress then
                        v1 = true

                        if promptState ~= PromptState.RobuxUpsell then
                            v1 = promptState == PromptState.UpsellInProgress
                        end
                    end

                    return v1
                end

                return false
            end

            v1 = true

            if promptState ~= PromptState.PurchaseInProgress then
                v1 = true

                if promptState ~= PromptState.RobuxUpsell then
                    v1 = promptState == PromptState.UpsellInProgress
                end
            end

            return v1
        end

        if FFlagSkipBuyDelayForExperienceShop and a1.isFromShopSkip() then
            if promptState ~= PromptState.PromptPurchase
                and promptState ~= PromptState.RobuxUpsell
                and promptState ~= PromptState.UpsellInProgress then
                v1 = true

                if promptState ~= PromptState.PromptPurchase then
                    v1 = true

                    if promptState ~= PromptState.PurchaseInProgress then
                        v1 = true

                        if promptState ~= PromptState.RobuxUpsell then
                            v1 = promptState == PromptState.UpsellInProgress
                        end
                    end
                end

                return v1
            end

            return false
        end

        v1 = true

        if promptState ~= PromptState.PromptPurchase then
            v1 = true

            if promptState ~= PromptState.PurchaseInProgress then
                v1 = true

                if promptState ~= PromptState.RobuxUpsell then
                    v1 = promptState == PromptState.UpsellInProgress
                end
            end
        end

        return v1
    end

    function a1.isWindowShowAndDoneAnimating() -- Line: 364; upvalues: a1 (val)
        return a1.state.isAnimating == false
    end

    a1.buyButtonUsesFoundationInputDelay = AppContext.get() == AppContext.Enum.IN_EXPERIENCE

    function a1.canConfirmInput() -- Line: 373; upvalues: Players (upval), a1 (val)
        if Players.LocalPlayer.GameplayPaused then
            return false
        end

        local v1 = a1.isWindowShowAndDoneAnimating()

        if not a1.hasDelayedInput() then
            return v1
        end

        local v2 = false

        if a1.state.doneAnimatingTime then
            v2 = 2.5 < os.clock() - a1.state.doneAnimatingTime
        end

        return v1 and v2
    end

    function a1.getConfirmButtonAction(a1_2, a2, a3)
        -- Line: 398
        -- upvalues: PromptState (upval), isRelevantRequestType (upval)
        -- upvalues: FFlagPurchasePromptIgnoreConfirmWhilePurchaseInProgress (upval), a1 (val)
        -- upvalues: logUnifiedPurchaseTelemetryCounter (upval), UnifiedPurchaseTelemetry (upval)
        -- upvalues: UnifiedPurchaseEventNameEnum (upval), PurchaseError (upval), isGenericChallengeResponse (upval)
        if a1_2 ~= PromptState.None and isRelevantRequestType(a2) then
            if FFlagPurchasePromptIgnoreConfirmWhilePurchaseInProgress
                and a1_2 == PromptState.PurchaseInProgress then
                return nil
            end

            if a1_2 ~= PromptState.PromptPurchase and a1_2 ~= PromptState.PurchaseInProgress then
                if FFlagPurchasePromptIgnoreConfirmWhilePurchaseInProgress
                    and a1_2 == PromptState.UpsellInProgress then
                    return nil
                end

                if a1_2 ~= PromptState.RobuxUpsell
                    and a1_2 ~= PromptState.UpsellInProgress
                    and a1_2 ~= PromptState.LeaveRobloxWarning then
                    if a1_2 ~= PromptState.U13PaymentModal
                        and a1_2 ~= PromptState.U13MonthlyThreshold1Modal
                        and a1_2 ~= PromptState.U13MonthlyThreshold2Modal
                        and a1_2 ~= PromptState.ParentalConsentWarningPaymentModal13To17 then
                        if a1_2 == PromptState.Error
                            and a3 == PurchaseError.TwoFactorNeededSettings then
                            return a1.props.onOpenSecuritySettings
                        end

                        if isGenericChallengeResponse(a3) then
                            return function() -- Line: 441; upvalues: a1 (upval), a3 (val)
                                a1.props.onOpenSecuritySettings(a3)
                            end
                        end

                        return a1.props.hideWindow
                    end

                    return a1.props.onScaryModalConfirm
                end

                return a1.props.onRobuxUpsell
            end

            if a1.props.isUserEligibleForUnifiedPurchaseFlow then
                local purchaseAnalyticsMetadata = a1.props.purchaseAnalyticsMetadata or {}
                logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedProductPurchaseModalBuyItemButtonClickedCounter, purchaseAnalyticsMetadata.surface, purchaseAnalyticsMetadata.productType)
                a1.emitUnifiedProductPurchaseFlowEvent(UnifiedPurchaseEventNameEnum.BuyItemModalBuyClicked)
            end

            return a1.props.onBuy
        end

        return nil
    end

    function a1.getCancelButtonAction(a1_2, a2)
        -- Line: 449
        -- upvalues: PromptState (upval), isRelevantRequestType (upval), a1 (val)
        if a1_2 ~= PromptState.None and isRelevantRequestType(a2) then
            return a1.props.hideWindow
        end

        return nil
    end

    function a1.confirmButtonPressed()
        -- Line: 457
        -- upvalues: a1 (val), RequestType (upval), PromptState (upval), PublishAssetAnalytics (upval)
        if a1.props.requestType == RequestType.AvatarCreationFee
            and a1.props.promptState == PromptState.PromptPurchase then
            PublishAssetAnalytics.sendButtonClicked(PublishAssetAnalytics.Section.BuyItemModal, PublishAssetAnalytics.Element.Buy)
        end

        local v1 = a1.getConfirmButtonAction(a1.props.promptState, a1.props.requestType, a1.props.purchaseError)

        if v1 ~= nil and a1.canConfirmInput() then
            v1()
        end
    end

    function a1.launchAfterPurchaseButtonShown()
        -- Line: 475
        -- upvalues: a1 (val), UnifiedPurchaseEventNameEnum (upval)
        a1.emitUnifiedProductPurchaseFlowEvent(UnifiedPurchaseEventNameEnum.LaunchAfterPurchaseButtonShown)
    end

    function a1.launchAfterPurchaseButtonPressed()
        -- Line: 482
        -- upvalues: a1 (val), UnifiedPurchaseEventNameEnum (upval), ExperienceService (upval)
        a1.emitUnifiedProductPurchaseFlowEvent(UnifiedPurchaseEventNameEnum.LaunchAfterPurchaseButtonClicked)

        local launchAfterPurchaseRootPlaceId = a1.props.launchAfterPurchaseRootPlaceId
        local purchaseCallbacks = a1.props.purchaseCallbacks

        if purchaseCallbacks then
            purchaseCallbacks = a1.props.purchaseCallbacks.onLaunchAfterPurchase
        end

        a1.confirmButtonPressed()

        task.defer(function()
            -- Line: 490
            -- upvalues: launchAfterPurchaseRootPlaceId (val), a1 (upval), UnifiedPurchaseEventNameEnum (upval)
            -- upvalues: purchaseCallbacks (val), ExperienceService (upval)
            local v1 = tonumber(launchAfterPurchaseRootPlaceId)

            if v1 == nil then
                return
            end

            a1.emitUnifiedProductPurchaseFlowEvent(UnifiedPurchaseEventNameEnum.ExperienceLaunchedAfterPurchase)

            if purchaseCallbacks then
                purchaseCallbacks()
            end

            ExperienceService:LaunchExperience(
                {placeId = v1},
                "PurchaseCompletionPlayButton"
            )
        end)
    end

    function a1.cancelButtonPressed()
        -- Line: 505
        -- upvalues: a1 (val), RequestType (upval), PromptState (upval), PublishAssetAnalytics (upval)
        -- upvalues: logUnifiedPurchaseTelemetryCounter (upval), UnifiedPurchaseTelemetry (upval)
        if a1.props.requestType == RequestType.AvatarCreationFee
            and a1.props.promptState == PromptState.PromptPurchase then
            PublishAssetAnalytics.sendButtonClicked(PublishAssetAnalytics.Section.BuyItemModal, PublishAssetAnalytics.Element.Cancel)
        end

        if a1.props.isUserEligibleForUnifiedPurchaseFlow then
            logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedProductPurchaseModalCancelButtonClickedCounter, a1.props.purchaseAnalyticsMetadata.surface, a1.props.purchaseAnalyticsMetadata.productType)
        end

        local v1 = a1.getCancelButtonAction(a1.props.promptState, a1.props.requestType)

        if v1 ~= nil then
            v1()
        end
    end

    function a1.configContextActionService(a1_2)
        -- Line: 530
        -- upvalues: WindowState (upval), ContextActionService (upval)
        -- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (upval), a1 (val), PromptState (upval)
        -- upvalues: RequestType (upval)
        if a1_2 ~= WindowState.Shown then
            ContextActionService:UnbindCoreAction("ProductPurchaseConfirmButtonBind")
            ContextActionService:UnbindCoreAction("ProductPurchaseCancelButtonBind")

            return
        end

        local v1 = ContextActionService
        local ButtonA = Enum.KeyCode.ButtonA

        v1:BindCoreAction(
            "ProductPurchaseConfirmButtonBind",
            function(a1_2, a2, a3)
                -- Line: 532
                -- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (upval), a1 (upval), PromptState (upval)
                -- upvalues: RequestType (upval)
                if FFlagLuaAppsEnablePromptVIPServerPurchase then
                    local props = a1.props
                    local v1 = false

                    if props.promptState == PromptState.PurchaseComplete then
                        v1 = props.requestType == RequestType.VIPServer
                    end

                    if v1 then
                        return Enum.ContextActionResult.Pass
                    end
                end

                if a2 == Enum.UserInputState.Begin then
                    a1.confirmButtonPressed()
                end
            end,
            false,
            ButtonA
        )

        v1 = ContextActionService
        local ButtonB = Enum.KeyCode.ButtonB

        v1:BindCoreAction(
            "ProductPurchaseCancelButtonBind",
            function(a1_2, a2, a3)
                -- Line: 542
                -- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (upval), a1 (upval), PromptState (upval)
                -- upvalues: RequestType (upval)
                if FFlagLuaAppsEnablePromptVIPServerPurchase then
                    local props = a1.props
                    local v1 = false

                    if props.promptState == PromptState.PurchaseComplete then
                        v1 = props.requestType == RequestType.VIPServer
                    end

                    if v1 then
                        return Enum.ContextActionResult.Pass
                    end
                end

                if a2 == Enum.UserInputState.Begin then
                    a1.cancelButtonPressed()
                end
            end,
            false,
            ButtonB
        )
    end

    function a1.getVPCModalType(a1) -- Line: 556; upvalues: PromptState (upval), VPCModalType (upval)
        if a1 == PromptState.EnablePurchaseVPCModal then
            return VPCModalType.toRawValue(VPCModalType.EnablePurchase)
        end

        return VPCModalType.toRawValue(VPCModalType.None)
    end

    function a1.onBuyItemButtonMounted(a1_2)
        -- Line: 563
        -- upvalues: a1 (val), logUnifiedPurchaseTelemetryCounter (upval), UnifiedPurchaseTelemetry (upval)
        -- upvalues: UnifiedPurchaseEventNameEnum (upval), FFlagAddPerformanceMetricsToUnifiedPurchaseModal (upval)
        -- upvalues: emitPerformanceMetrics (upval), Constants (upval)
        -- types: a1_2: userdata?
        local purchaseAnalyticsMetadata = a1.props.purchaseAnalyticsMetadata or {}
        logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedProductPurchaseModalShownCounter, purchaseAnalyticsMetadata.surface, purchaseAnalyticsMetadata.productType)
        a1.emitUnifiedProductPurchaseFlowEvent(UnifiedPurchaseEventNameEnum.BuyItemModalShown)

        if FFlagAddPerformanceMetricsToUnifiedPurchaseModal
            and purchaseAnalyticsMetadata
            and purchaseAnalyticsMetadata.surface then
            emitPerformanceMetrics(Constants.PerformanceMetrics.IntervalName.ProductPurchaseContainerShown, purchaseAnalyticsMetadata.surface)
        end

        if a1.props.purchaseCallbacks and a1.props.purchaseCallbacks.onBuyItemButtonMounted then
            a1.props.purchaseCallbacks.onBuyItemButtonMounted(a1_2)
        end
    end
end

function v1.didMount(a1)
    -- Line: 589
    -- upvalues: WindowState (val), isRelevantRequestType (val), u349 (val), GuiService (val)
    local purchaseFlow = a1.props.purchaseFlow
    local requestType = a1.props.requestType

    if a1.props.windowState == WindowState.Shown
        and isRelevantRequestType(requestType, purchaseFlow) then
        a1:setState({isAnimating = true})
        a1.configContextActionService(a1.props.windowState)

        if u349 then
            GuiService:SetPurchasePromptIsShown(true)
            return
        end

        GuiService.SetPurchasePromptIsShown(true)
    end
end

function v1.willUpdate(a1, a2) -- Line: 608
    if a1.props.expectedPrice ~= a2.expectedPrice then
        a1:setState({})
    end
end

function v1.didUpdate(a1, a2, a3)
    -- Line: 614
    -- upvalues: FFlagEnablePurchaseFlowUUIDMigration (val), PromptState (val), HttpService (val), LoggingProtocol (val)
    -- upvalues: PurchaseFlowUUIDTelemetry (val), FFlagPurchasePromptGamePausedOnlyHideShownWindow (val), Players (val)
    -- upvalues: WindowState (val), isRelevantRequestType (val), GuiService (val), RequestType (val)
    -- upvalues: PublishAssetAnalytics (val)
    if not FFlagEnablePurchaseFlowUUIDMigration
        and a1.props.promptState ~= a2.promptState
        and a1.props.promptState == PromptState.None then
        a1.props.setPurchaseFlowUUID((HttpService:GenerateGUID(false)))

        LoggingProtocol.default:logRobloxTelemetryCounter(
            PurchaseFlowUUIDTelemetry.ProductPurchaseContainerMigrationCounter,
            1,
            {method = "ProductPurchaseContainerDidUpdate"}
        )
    end

    if not FFlagPurchasePromptGamePausedOnlyHideShownWindow then
        if Players.LocalPlayer.GameplayPaused then
            a1.props.onAnalyticEvent(
                "PurchasePromptGamePausedDetected",
                {place_id = game.PlaceId}
            )

            a1.props.hideWindow()
        end
    elseif Players.LocalPlayer.GameplayPaused and a1.props.windowState == WindowState.Shown then
        a1.props.onAnalyticEvent(
            "PurchasePromptGamePausedDetected",
            {place_id = game.PlaceId}
        )

        a1.props.hideWindow()
    end

    local purchaseFlow = a1.props.purchaseFlow
    local requestType = a1.props.requestType

    if a2.windowState ~= a1.props.windowState
        and isRelevantRequestType(requestType, purchaseFlow) then
        a1:setState({isAnimating = true})
        a1.configContextActionService(a1.props.windowState)
        GuiService:SetPurchasePromptIsShown(a1.props.windowState == WindowState.Shown)

        if a1.props.windowState == WindowState.Hidden then
            a1.props.completeRequest()
        end
    end

    if requestType == RequestType.AvatarCreationFee
        and a1.props.promptState == PromptState.PurchaseComplete
        and a2.promptState ~= PromptState.PurchaseComplete then
        PublishAssetAnalytics.sendPageLoad(PublishAssetAnalytics.Section.ProcessCompleteModal)
    end

    if a2.promptState ~= a1.props.promptState then
        a1.emitPurchaseFlowEvent("ViewShown")
    end
end

function v1.getMessageKeysFromPromptState(a1)
    -- Line: 680
    -- upvalues: PromptState (val), PurchaseError (val), LocalizationService (val), isGenericChallengeResponse (val)
    local promptState = a1.props.promptState
    local productInfo = a1.props.productInfo
    local purchaseError = a1.props.purchaseError

    if promptState == PromptState.PurchaseComplete then
        return {
            messageText = {
                key = "CoreScripts.PurchasePrompt.PurchaseMessage.Succeeded",
                params = {ITEM_NAME = productInfo.name},
            },
            okText = {key = "CoreScripts.PurchasePrompt.Button.OK"},
            titleText = {key = "CoreScripts.PurchasePrompt.Title.BuyItem"},
        }
    end

    if promptState == PromptState.U13PaymentModal then
        return {
            messageText = {key = "CoreScripts.PurchasePrompt.PurchaseDetails.ScaryModalOne"},
            okText = {key = "CoreScripts.PurchasePrompt.Button.OK"},
            titleText = {key = "CoreScripts.PurchasePrompt.Title.BuyItem"},
        }
    end

    if promptState == PromptState.U13MonthlyThreshold1Modal then
        return {
            messageText = {key = "CoreScripts.PurchasePrompt.PurchaseDetails.ScaryModalTwo"},
            okText = {key = "CoreScripts.PurchasePrompt.Button.OK"},
            titleText = {key = "CoreScripts.PurchasePrompt.Title.BuyItem"},
        }
    end

    if promptState == PromptState.U13MonthlyThreshold2Modal then
        return {
            messageText = {key = "CoreScripts.PurchasePrompt.PurchaseDetails.ScaryModalParental"},
            okText = {key = "CoreScripts.PurchasePrompt.Button.OK"},
            titleText = {key = "CoreScripts.PurchasePrompt.Title.BuyItem"},
        }
    end

    if promptState == PromptState.ParentalConsentWarningPaymentModal13To17 then
        return {
            messageText = {key = "CoreScripts.PurchasePrompt.PurchaseDetails.ParentalConsent"},
            okText = {key = "CoreScripts.PurchasePrompt.Button.OK"},
            titleText = {key = "CoreScripts.PurchasePrompt.Title.BuyItem"},
        }
    end

    if promptState ~= PromptState.Error then
        return
    end

    if purchaseError == PurchaseError.UnknownFailure then
        return {
            messageText = {
                key = LocalizationService.getErrorKey(purchaseError),
                params = {ITEM_NAME = productInfo.name},
            },
            okText = {key = "CoreScripts.PurchasePrompt.Button.OK"},
            titleText = {key = "CoreScripts.PremiumModal.Title.Error"},
        }
    end

    if purchaseError ~= PurchaseError.TwoFactorNeededSettings
        and not isGenericChallengeResponse(purchaseError) then
        return {
            messageText = {key = LocalizationService.getErrorKey(purchaseError)},
            okText = {key = "CoreScripts.PurchasePrompt.Button.OK"},
            titleText = {key = "CoreScripts.PremiumModal.Title.Error"},
        }
    end

    return {
        messageText = {key = "CoreScripts.PurchasePrompt.PurchaseFailed.Enable2SVLogout"},
        okText = {key = "CoreScripts.PurchasePrompt.Button.Settings"},
        cancelText = {key = "CoreScripts.PurchasePrompt.CancelPurchase.Cancel"},
        titleText = {key = "CoreScripts.PurchasePrompt.Title.VerificationRequired"},
    }
end

function v1:determinePrompt()
    -- Line: 749
    -- upvalues: WindowState (val), PromptState (val), isRelevantRequestType (val)
    -- upvalues: FFlagUnifiedPurchaseAddSkeleton (val), FFlagEnableUnifiedPurchaseFlowForDevSubs (val)
    -- upvalues: RequestType (val), PurchaseClientSessionIdType (val), SurfaceName (val)
    -- upvalues: FFlagVIPServerPlusUpsellUsePrivateServerUpsellSurface (val), RobloxSubscriptionPurchaseApp (val)
    -- upvalues: RobloxSubscriptionFlowCompleteReason (val)
    -- upvalues: FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal (val), AppContext (val)
    -- upvalues: SurfaceContext (val), deriveCartPricingView (val), getUnifiedPurchaseModalType (val)
    -- upvalues: UnifiedPurchaseModalTypeEnum (val), shouldShowBlackbirdUpsell (val)
    -- upvalues: FFlagBlackbirdUpsellGateResaleAndTimedOption (val), getBlackbirdUpsellBannerProductInfo (val)
    -- upvalues: FFlagEnableSubscriptionUpsellUnifiedPurchaseEventTelemetry (val), UnifiedPurchaseEventNameEnum (val)
    -- upvalues: FFlagEnableBlackbirdUpsellImpressionGating (val), BlackbirdUpsellImpressionTracker (val)
    -- upvalues: FFlagAddCenterDialogForUnifiedPurchaseModal (val), Roact (val), UnifiedProductPurchaseModalV2 (val)
    -- upvalues: FFlagPurchasePromptSubtitleForTimedOptions (val), FFlagSkipBuyDelayForExperienceShop (val)
    -- upvalues: UnifiedProductPurchaseModal (val), FFlagLuaAppsEnablePromptVIPServerPurchase (val)
    -- upvalues: FFlagUnifiedPurchaseFlowMarketplaceUIImprovements (val), ProductPurchaseSurface (val)
    -- upvalues: DesktopUpsellExperiment (val), ProductPurchaseModal (val), ProductPurchase (val)
    -- upvalues: RobuxUpsellModal (val), ProductPurchaseRobuxUpsell (val), GetFFlagOpenVngTosForVngRobuxUpsell (val)
    -- upvalues: getAppFeaturePolicies (val), LeaveRobloxAlert (val), React (val), VIPServerPostPurchaseContainer (val)
    -- upvalues: InteractiveAlert (val), RobloxTranslator (val), ButtonType (val), PurchaseError (val)
    -- upvalues: isGenericChallengeResponse (val), ProductPurchasePrompt (val), Images (val)
    -- upvalues: FFlagAddSurfaceAndProductTypeToPromptCounter (val), Animator (val), VerifiedParentalConsentDialog (val)
    -- upvalues: RobuxUpsellModalTooExpensiveFallback (val), FFlagPurchaseModalTimedOptionExtension (val)
    local purchaseFlow = self.props.purchaseFlow
    local promptState = self.props.promptState
    local requestType = self.props.requestType
    local purchaseError = self.props.purchaseError
    local productInfo = self.props.productInfo
    local accountInfo = self.props.accountInfo
    local isTestPurchase = self.props.isTestPurchase

    if self.props.windowState ~= WindowState.Shown then
        return nil
    end

    if promptState ~= PromptState.None then
        local v1 = isRelevantRequestType
        local v2 = if not FFlagUnifiedPurchaseAddSkeleton then nil else promptState

        if v1(requestType, purchaseFlow, v2) then
            local buyButtonUsesFoundationInputDelay, buyButtonUsesFoundationInputDelay_2, createElement_10,
                createElement_11, createElement_12, onBuyItemButtonMounted, price, productPrice, productPrice_2,
                requestType_2, u604, v3, v4, v5, v6, v7, v8

            if promptState ~= PromptState.PromptPurchase
                and promptState ~= PromptState.PurchaseInProgress then
                if FFlagUnifiedPurchaseAddSkeleton and promptState == PromptState.InitializingPurchase then
                    if not self.props.isUserEligibleForUnifiedPurchaseFlow then
                        if DesktopUpsellExperiment.shouldShowNewModal() then
                            createElement_12 = Roact.createElement
                            v3 = {
                                screenSize = self.state.screenSize,
                                product = {
                                    itemIcon = productInfo.imageUrl,
                                    itemName = productInfo.name,
                                    itemRobuxCost = self.props.productPrice,
                                },
                                balanceAmount = accountInfo.balance,
                            }
                            v2 = game:DefineFastFlag("BalanceNotShowingInExperimentIssueFix", false)
                                and not accountInfo.hasFailed
                            v3.balanceAmountValid = v2
                            v3.buttons = {
                                isDisabled = promptState == PromptState.PurchaseInProgress,
                                buyItemActivated = self.confirmButtonPressed,
                                buyItemControllerIcon = if not self.props.isGamepadEnabled then
                                    nil
                                else
                                    "rbxasset://textures/ui/Controls/DesignSystem/ButtonA.png",
                                buyItemIsDelayedInput = self.hasDelayedInput(),
                                buyItemEnableInputDelayed = self.isWindowShowAndDoneAnimating(),
                                cancelActivated = self.cancelButtonPressed,
                            }

                            return createElement_12(ProductPurchaseModal, v3)
                        end

                        return Roact.createElement(
                            ProductPurchase,
                            {
                                screenSize = self.state.screenSize,
                                isDisabled = promptState == PromptState.PurchaseInProgress,
                                model = self.props.humanoidModel,
                                itemIcon = productInfo.imageUrl,
                                itemName = productInfo.name,
                                itemRobuxCost = self.props.productPrice,
                                currentBalance = accountInfo.balance,
                                currentBalanceValid = not accountInfo.hasFailed,
                                testPurchase = isTestPurchase,
                                isDelayedInput = self.hasDelayedInput(),
                                enableInputDelayed = self.isWindowShowAndDoneAnimating(),
                                buyItemControllerIcon = if not self.props.isGamepadEnabled then
                                    nil
                                else
                                    "rbxasset://textures/ui/Controls/DesignSystem/ButtonA.png",
                                cancelControllerIcon = if not self.props.isGamepadEnabled then
                                    nil
                                else
                                    "rbxasset://textures/ui/Controls/DesignSystem/ButtonB.png",
                                buyItemActivated = self.confirmButtonPressed,
                                cancelPurchaseActivated = self.cancelButtonPressed,
                                isLuobu = self.state.isLuobu,
                            }
                        )
                    end

                    productPrice = self.props.productPrice

                    if not FFlagEnableUnifiedPurchaseFlowForDevSubs
                        or requestType ~= RequestType.DeveloperSubscription then
                        v1 = false
                    else
                        v1 = false

                        if productInfo.displayPrice ~= nil then
                            v1 = productPrice == 0
                        end
                    end

                    function v8()
                        -- Line: 788
                        -- upvalues: self (val), PromptState (upval), WindowState (upval)
                        -- upvalues: PurchaseClientSessionIdType (upval), SurfaceName (upval)
                        -- upvalues: FFlagVIPServerPlusUpsellUsePrivateServerUpsellSurface (upval), requestType (val)
                        -- upvalues: RequestType (upval), RobloxSubscriptionPurchaseApp (upval)
                        -- upvalues: RobloxSubscriptionFlowCompleteReason (upval)
                        -- upvalues: FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal (upval)
                        -- upvalues: AppContext (upval), SurfaceContext (upval)
                        self.props.setPromptState(PromptState.BlackbirdUpsellInProgress)
                        self.props.setWindowState(WindowState.Suspended)

                        local purchaseFlowUUID = self.props.purchaseFlowUUID
                        local v1 = if not purchaseFlowUUID then
                            nil
                        else
                            if purchaseFlowUUID == "" then nil else purchaseFlowUUID
                        local v2 = if not v1 then
                            nil
                        else
                            {
                                clientSessionIdType = PurchaseClientSessionIdType.PurchaseFlowUUID,
                                clientSessionId = v1,
                            }
                        local UnifiedProductPurchaseModal = SurfaceName.UnifiedProductPurchaseModal

                        if FFlagVIPServerPlusUpsellUsePrivateServerUpsellSurface
                            and requestType == RequestType.VIPServer then
                            UnifiedProductPurchaseModal = SurfaceName.PrivateServerUpsell
                        end

                        local initiateRobloxSubscriptionPurchase = RobloxSubscriptionPurchaseApp.initiateRobloxSubscriptionPurchase
                        local v3 = {
                            onFlowComplete = function(a1)
                                -- Line: 814
                                -- upvalues: RobloxSubscriptionFlowCompleteReason (upval)
                                -- upvalues: FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal (upval)
                                -- upvalues: self (upval)
                                if a1 == RobloxSubscriptionFlowCompleteReason.UpsellPurchaseSucceeded then
                                    if FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal
                                        and self.props.purchaseCallbacks
                                        and self.props.purchaseCallbacks.onRobloxSubscriptionUpsellSuccess then
                                        self.props.purchaseCallbacks.onRobloxSubscriptionUpsellSuccess()
                                    end

                                    self.props.retryPurchaseAfterUpsell()

                                    return
                                end

                                if a1 == RobloxSubscriptionFlowCompleteReason.UpsellDismissed
                                    or a1 == RobloxSubscriptionFlowCompleteReason.UpsellPurchaseFailed then
                                    self.props.completeRequest()
                                    return
                                end

                                self.props.completeRequest()
                            end,
                            onBackButtonActivated = function() -- Line: 836; upvalues: self (upval), PromptState (upval), WindowState (upval)
                                self.props.setPromptState(PromptState.PromptPurchase)
                                self.props.setWindowState(WindowState.Shown)
                            end,
                        }
                        local v4 = if not v2 then nil else {clientSessionId = v2}

                        initiateRobloxSubscriptionPurchase(
                            {showBackButton = true},
                            v3,
                            nil,
                            UnifiedProductPurchaseModal,
                            if AppContext.get() ~= AppContext.Enum.IN_APP then SurfaceContext.InGame else SurfaceContext.InApp,
                            nil,
                            v4
                        )
                    end

                    price = if not v1 then self.props.price else nil
                    v2 = deriveCartPricingView(self.props.cartPricingResponse)
                    v4 = getUnifiedPurchaseModalType(requestType)
                    productPrice_2 = self.props.productPrice

                    if not v1 and v2 ~= nil and v4 == UnifiedPurchaseModalTypeEnum.MultiItem then
                        productPrice_2 = v2.priceAfterDiscount
                    end

                    requestType_2 = self.props.requestType
                    u604 = if not shouldShowBlackbirdUpsell(price, requestType_2, v1, if not FFlagBlackbirdUpsellGateResaleAndTimedOption then nil else self.props.productPayload) then
                        nil
                    else
                        if not self.props.robloxSubscriptionProducts then
                            nil
                        else
                            getBlackbirdUpsellBannerProductInfo(self.props.robloxSubscriptionProducts)
                    onBuyItemButtonMounted = if FFlagEnableSubscriptionUpsellUnifiedPurchaseEventTelemetry then
                        function(a1)
                            -- Line: 880
                            -- upvalues: self (val), FFlagEnableSubscriptionUpsellUnifiedPurchaseEventTelemetry (upval)
                            -- upvalues: u604 (val), UnifiedPurchaseEventNameEnum (upval)
                            -- upvalues: FFlagEnableBlackbirdUpsellImpressionGating (upval)
                            -- upvalues: BlackbirdUpsellImpressionTracker (upval)
                            -- types: a1: userdata?
                            self.onBuyItemButtonMounted(a1)

                            if FFlagEnableSubscriptionUpsellUnifiedPurchaseEventTelemetry and u604 then
                                self.emitUnifiedProductPurchaseFlowEvent(UnifiedPurchaseEventNameEnum.SubscriptionUpsellBannerShown)
                            end

                            if FFlagEnableBlackbirdUpsellImpressionGating and u604 then
                                BlackbirdUpsellImpressionTracker.incrementImpressionCount()
                            end
                        end
                    else
                        if not FFlagEnableBlackbirdUpsellImpressionGating then
                            self.onBuyItemButtonMounted
                        else
                            function(a1)
                                -- Line: 880
                                -- upvalues: self (val)
                                -- upvalues: FFlagEnableSubscriptionUpsellUnifiedPurchaseEventTelemetry (upval)
                                -- upvalues: u604 (val), UnifiedPurchaseEventNameEnum (upval)
                                -- upvalues: FFlagEnableBlackbirdUpsellImpressionGating (upval)
                                -- upvalues: BlackbirdUpsellImpressionTracker (upval)
                                -- types: a1: userdata?
                                self.onBuyItemButtonMounted(a1)

                                if FFlagEnableSubscriptionUpsellUnifiedPurchaseEventTelemetry and u604 then
                                    self.emitUnifiedProductPurchaseFlowEvent(UnifiedPurchaseEventNameEnum.SubscriptionUpsellBannerShown)
                                end

                                if FFlagEnableBlackbirdUpsellImpressionGating and u604 then
                                    BlackbirdUpsellImpressionTracker.incrementImpressionCount()
                                end
                            end

                    function v5(a1, a2)
                        -- Line: 895
                        -- upvalues: self (val), RequestType (upval)
                        -- types: a1: boolean, a2: table?
                        if a2 == nil then
                            return
                        end

                        local requestType = self.props.requestType

                        if requestType ~= RequestType.GamePass
                            and requestType ~= RequestType.Product then
                            self.props.fetchCartPricing(a2)
                            return
                        end

                        self.props.fetchInGameItemCartPricing(a2)
                    end

                    if FFlagAddCenterDialogForUnifiedPurchaseModal
                        and AppContext.get() == AppContext.Enum.IN_APP then
                        createElement_10 = Roact.createElement
                        v6 = {
                            product = {
                                itemIcon = productInfo.imageUrl,
                                itemName = productInfo.name,
                                itemRobuxCost = if not v1 then productPrice_2 else nil,
                                itemDisplayPrice = if not v1 then nil else productInfo.displayPrice,
                                itemPrice = price,
                                model = self.props.humanoidModel,
                            },
                        }
                        v6.subtitleView = if not FFlagPurchasePromptSubtitleForTimedOptions then
                            nil
                        else
                            self.props.subtitleView
                        v7 = {buyItemActivated = self.confirmButtonPressed}
                        buyButtonUsesFoundationInputDelay = self.isWindowShowAndDoneAnimating()
                            and self.buyButtonUsesFoundationInputDelay
                                and not (FFlagSkipBuyDelayForExperienceShop and self.isFromShopSkip())
                        v7.buyItemEnableInputDelayed = buyButtonUsesFoundationInputDelay
                        v7.cancelActivated = self.cancelButtonPressed
                        v7.isDisabled = promptState == PromptState.PurchaseInProgress
                        v6.buttons = v7
                        v6.postPurchaseActions = self.props.postPurchaseActions
                        v6.setPostPurchaseActions = self.props.setPostPurchaseActions
                        v6.onBuyItemButtonMounted = onBuyItemButtonMounted
                        v6.purchaseModalType = getUnifiedPurchaseModalType(self.props.requestType)
                        v6.robuxBalanceAmount = accountInfo.balance
                        v6.isTestPurchase = isTestPurchase
                        v6.isLoading = if not FFlagUnifiedPurchaseAddSkeleton then
                            nil
                        else
                            promptState == PromptState.InitializingPurchase
                        v6.isCartPricingLoading = self.props.isCartPricingLoading
                        v6.onBlackbirdUpsellActivated = v8
                        v6.BlackbirdUpsellBannerProductInfo = u604
                        v6.cartPricingResponse = self.props.cartPricingResponse
                        v6.onCartOfferAppliedChanged = v5

                        return createElement_10(UnifiedProductPurchaseModalV2, v6)
                    end

                    createElement_11 = Roact.createElement
                    v6 = {}
                    v6.product = {
                        itemIcon = productInfo.imageUrl,
                        itemName = productInfo.name,
                        itemRobuxCost = if not v1 then self.props.productPrice else nil,
                        itemDisplayPrice = if not v1 then nil else productInfo.displayPrice,
                        itemPrice = price,
                        model = self.props.humanoidModel,
                    }
                    v7 = {buyItemActivated = self.confirmButtonPressed}
                    buyButtonUsesFoundationInputDelay_2 = self.isWindowShowAndDoneAnimating()
                        and self.buyButtonUsesFoundationInputDelay
                            and not (FFlagSkipBuyDelayForExperienceShop and self.isFromShopSkip())
                    v7.buyItemEnableInputDelayed = buyButtonUsesFoundationInputDelay_2
                    v7.cancelActivated = self.cancelButtonPressed
                    v7.isDisabled = promptState == PromptState.PurchaseInProgress
                    v6.buttons = v7
                    v6.postPurchaseActions = self.props.postPurchaseActions
                    v6.setPostPurchaseActions = self.props.setPostPurchaseActions
                    v6.onBuyItemButtonMounted = onBuyItemButtonMounted
                    v6.purchaseModalType = getUnifiedPurchaseModalType(self.props.requestType)
                    v6.robuxBalanceAmount = accountInfo.balance
                    v6.isTestPurchase = isTestPurchase
                    v6.isMonthlyPrice = if not FFlagLuaAppsEnablePromptVIPServerPurchase then
                        nil
                    else
                        productInfo.isMonthlyPrice
                    v6.isFreeWithRobloxPlus = if not FFlagLuaAppsEnablePromptVIPServerPurchase then
                        nil
                    else
                        productInfo.isFreeWithRobloxPlus
                    v6.isCartPricingLoading = self.props.isCartPricingLoading
                    v6.onBlackbirdUpsellActivated = v8
                    v6.BlackbirdUpsellBannerProductInfo = u604
                    v6.cartPricingResponse = self.props.cartPricingResponse
                    v6.onCartOfferAppliedChanged = v5
                    v6.hideUserRobuxBalance = v1
                        or (if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
                            nil
                        else
                            self.props.purchaseAnalyticsMetadata
                                and self.props.purchaseAnalyticsMetadata.surface
                                    == ProductPurchaseSurface.Catalog)

                    return createElement_11(UnifiedProductPurchaseModal, v6)
                end

                if promptState ~= PromptState.RobuxUpsell
                    and promptState ~= PromptState.UpsellInProgress then
                    local createElement_4, economicRestrictionError

                    if promptState == PromptState.LeaveRobloxWarning then
                        return Roact.createElement(
                            LeaveRobloxAlert,
                            {
                                screenSize = self.state.screenSize,
                                cancelActivated = self.cancelButtonPressed,
                                continueActivated = self.confirmButtonPressed,
                            }
                        )
                    end

                    if FFlagLuaAppsEnablePromptVIPServerPurchase then
                        local props_2 = self.props
                        v1 = false

                        if props_2.promptState == PromptState.PurchaseComplete then
                            v1 = props_2.requestType == RequestType.VIPServer
                        end

                        if v1 then
                            return React.createElement(
                                VIPServerPostPurchaseContainer,
                                {onClose = self.props.hideWindow}
                            )
                        end
                    end

                    if promptState == PromptState.PurchaseComplete
                        and requestType == RequestType.AvatarCreationFee then
                        return Roact.createElement(
                            InteractiveAlert,
                            {
                                bodyText = RobloxTranslator:FormatByKey("CoreScripts.PublishAvatarPrompt.PurchaseCompleteDescription"),
                                buttonStackInfo = {
                                    buttons = {
                                        {
                                            buttonType = ButtonType.PrimarySystem,
                                            props = {
                                                onActivated = self.confirmButtonPressed,
                                                text = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.ResultModalOk"),
                                                inputIcon = if not self.props.isGamepadEnabled then
                                                    nil
                                                else
                                                    "rbxasset://textures/ui/Controls/DesignSystem/ButtonA.png",
                                            },
                                        },
                                    },
                                },
                                screenSize = self.state.screenSize,
                                title = RobloxTranslator:FormatByKey("CoreScripts.BulkPurchasePrompt.CompletedPrompt.SuccessHeading"),
                            }
                        )
                    end

                    if promptState == PromptState.Error
                        and purchaseError == PurchaseError.TwoFactorNeededSettings then
                        createElement_4 = React.createElement
                        v3 = {
                            includeCancelButton = true,
                            screenSize = self.state.screenSize,
                            titleIcon = Images["icons/status/error_large"],
                            promptState = promptState,
                            productInfo = productInfo,
                            purchaseError = purchaseError,
                        }
                        economicRestrictionError = self.props.economicRestrictionError or {}
                        v3.economicRestrictionError = economicRestrictionError
                        v3.isGamepadEnabled = self.props.isGamepadEnabled
                        v3.cancelButtonPressed = self.cancelButtonPressed
                        v3.confirmButtonPressed = self.confirmButtonPressed
                        v3.isGenericChallengeResponse = isGenericChallengeResponse
                        v3.useUnifiedPurchaseCompletionModal = self.props.isUserEligibleForUnifiedPurchaseFlow
                        v3.surface = if not FFlagAddSurfaceAndProductTypeToPromptCounter then
                            nil
                        else
                            self.props.purchaseAnalyticsMetadata
                                and self.props.purchaseAnalyticsMetadata.surface
                        v3.productType = if not FFlagAddSurfaceAndProductTypeToPromptCounter then
                            nil
                        else
                            self.props.purchaseAnalyticsMetadata
                                and self.props.purchaseAnalyticsMetadata.productType

                        return createElement_4(ProductPurchasePrompt, v3)
                    end

                    if isGenericChallengeResponse(purchaseError) then
                        createElement_4 = React.createElement
                        v3 = {
                            includeCancelButton = true,
                            screenSize = self.state.screenSize,
                            titleIcon = Images["icons/status/error_large"],
                            promptState = promptState,
                            productInfo = productInfo,
                            purchaseError = purchaseError,
                        }
                        economicRestrictionError = self.props.economicRestrictionError or {}
                        v3.economicRestrictionError = economicRestrictionError
                        v3.isGamepadEnabled = self.props.isGamepadEnabled
                        v3.cancelButtonPressed = self.cancelButtonPressed
                        v3.confirmButtonPressed = self.confirmButtonPressed
                        v3.isGenericChallengeResponse = isGenericChallengeResponse
                        v3.useUnifiedPurchaseCompletionModal = self.props.isUserEligibleForUnifiedPurchaseFlow
                        v3.surface = if not FFlagAddSurfaceAndProductTypeToPromptCounter then
                            nil
                        else
                            self.props.purchaseAnalyticsMetadata
                                and self.props.purchaseAnalyticsMetadata.surface
                        v3.productType = if not FFlagAddSurfaceAndProductTypeToPromptCounter then
                            nil
                        else
                            self.props.purchaseAnalyticsMetadata
                                and self.props.purchaseAnalyticsMetadata.productType

                        return createElement_4(ProductPurchasePrompt, v3)
                    end

                    if promptState == PromptState.EnablePurchaseVPCModal then
                        return Roact.createElement(
                            Animator,
                            {
                                shouldAnimate = true,
                                shouldShow = promptState == PromptState.EnablePurchaseVPCModal,
                                renderChildren = function()
                                    -- Line: 1160
                                    -- upvalues: Roact (upval), VerifiedParentalConsentDialog (upval), self (val)
                                    -- upvalues: promptState (val)
                                    return Roact.createElement(
                                        VerifiedParentalConsentDialog,
                                        {
                                            isActionable = false,
                                            screenSize = self.state.screenSize,
                                            modalType = self.getVPCModalType(promptState),
                                            onDismiss = function() -- Line: 1165; upvalues: self (upval)
                                                self.confirmButtonPressed()
                                            end,
                                        }
                                    )
                                end,
                            }
                        )
                    end

                    if promptState == PromptState.Error
                        and purchaseError == PurchaseError.NotEnoughRobuxXbox
                        and DesktopUpsellExperiment.shouldShowNewModal() then
                        return Roact.createElement(
                            RobuxUpsellModalTooExpensiveFallback,
                            {
                                screenSize = self.state.screenSize,
                                product = {
                                    itemIcon = productInfo.imageUrl,
                                    itemName = productInfo.name,
                                    itemRobuxCost = self.props.productPrice,
                                },
                                balanceAmount = accountInfo.balance,
                                doneActivated = function() -- Line: 1186; upvalues: self (val)
                                    self.cancelButtonPressed()
                                    self.emitPurchaseFlowEvent("UserInput", "Cancel")
                                end,
                            }
                        )
                    end

                    v1 = false

                    if promptState == PromptState.PurchaseComplete then
                        v1 = self.props.launchAfterPurchaseRootPlaceId ~= nil
                    end

                    local createElement_7 = React.createElement
                    v2 = {
                        includeCancelButton = false,
                        screenSize = self.state.screenSize,
                        promptState = promptState,
                        productInfo = productInfo,
                        purchaseError = purchaseError,
                    }
                    local economicRestrictionError_2 = self.props.economicRestrictionError or {}
                    v2.economicRestrictionError = economicRestrictionError_2
                    v2.isGamepadEnabled = self.props.isGamepadEnabled
                    v2.cancelButtonPressed = self.cancelButtonPressed
                    v2.confirmButtonPressed = self.confirmButtonPressed
                    v2.isGenericChallengeResponse = isGenericChallengeResponse
                    v2.useUnifiedPurchaseCompletionModal = self.props.isUserEligibleForUnifiedPurchaseFlow
                    v2.isMultiItem = (getUnifiedPurchaseModalType(self.props.requestType))
                        == UnifiedPurchaseModalTypeEnum.MultiItem
                    v2.timedOptionDays = if not FFlagPurchasePromptSubtitleForTimedOptions then
                        nil
                    else
                        self.props.timedOptionDays
                    v2.completionMessage = if not FFlagPurchaseModalTimedOptionExtension then
                        nil
                    else
                        self.props.completionMessage
                    v2.launchAfterPurchaseButtonPressed = if not v1 then
                        nil
                    else
                        self.launchAfterPurchaseButtonPressed
                    v2.launchAfterPurchaseButtonShown = if not v1 then
                        nil
                    else
                        self.launchAfterPurchaseButtonShown
                    v2.surface = if not FFlagAddSurfaceAndProductTypeToPromptCounter then
                        nil
                    else
                        self.props.purchaseAnalyticsMetadata
                            and self.props.purchaseAnalyticsMetadata.surface
                    v2.productType = if not FFlagAddSurfaceAndProductTypeToPromptCounter then
                        nil
                    else
                        self.props.purchaseAnalyticsMetadata
                            and self.props.purchaseAnalyticsMetadata.productType

                    return createElement_7(ProductPurchasePrompt, v2)
                end

                if DesktopUpsellExperiment.shouldShowNewModal() then
                    local createElement_8 = Roact.createElement
                    v3 = {screenSize = self.state.screenSize}
                    v3.product = {
                        model = self.props.humanoidModel,
                        itemIcon = productInfo.imageUrl,
                        itemName = productInfo.name,
                        itemRobuxCost = self.props.productPrice,
                    }
                    v3.upsell = {
                        balanceAmount = accountInfo.balance,
                        robuxPurchaseAmount = self.props.robuxPurchaseAmount,
                        robuxPurchaseAmountBeforeBonus = self.props.robuxAmountBeforeBonus,
                        robuxPurchaseCost = self.props.robuxPurchaseCost,
                    }
                    v2 = {
                        buyItemActivated = function() -- Line: 1053; upvalues: self (val)
                            self.confirmButtonPressed()
                            self.emitPurchaseFlowEvent("UserInput", "Buy")
                        end,
                    }
                    v2.buyItemDisabled = promptState == PromptState.UpsellInProgress
                    v2.buyItemControllerIcon = if not self.props.isGamepadEnabled then
                        nil
                    else
                        "rbxasset://textures/ui/Controls/DesignSystem/ButtonA.png"
                    v2.buyItemisDelayedInput = self.hasDelayedInput()
                    v4 = self.isWindowShowAndDoneAnimating()
                        and not (FFlagSkipBuyDelayForExperienceShop and self.isFromShopSkip())
                    v2.buyItemEnableInputDelayed = v4

                    function v2.cancelPurchaseActivated() -- Line: 1063; upvalues: self (val)
                        self.cancelButtonPressed()
                        self.emitPurchaseFlowEvent("UserInput", "Cancel")
                    end

                    v2.cancelControllerIcon = if not self.props.isGamepadEnabled then
                        nil
                    else
                        "rbxasset://textures/ui/Controls/DesignSystem/ButtonB.png"
                    v2.opensBuyRobuxPage = DesktopUpsellExperiment.getVariant()
                        == DesktopUpsellExperiment.variants.OpenRobuxStore
                    v3.buttons = v2

                    return createElement_8(RobuxUpsellModal, v3)
                end

                local createElement_9 = Roact.createElement
                v3 = {screenSize = self.state.screenSize}
                v3.isDisabled = promptState == PromptState.UpsellInProgress
                v3.model = self.props.humanoidModel
                v3.itemIcon = productInfo.imageUrl
                v3.itemName = productInfo.name
                v3.itemRobuxCost = self.props.productPrice
                v3.robuxPurchaseAmount = self.props.robuxPurchaseAmount
                v3.robuxPurchaseAmountBeforeBonus = self.props.robuxAmountBeforeBonus
                v3.balanceAmount = accountInfo.balance
                v3.isDelayedInput = self.hasDelayedInput()
                v2 = self.isWindowShowAndDoneAnimating()
                    and not (FFlagSkipBuyDelayForExperienceShop and self.isFromShopSkip())
                v3.enableInputDelayed = v2
                v3.buyItemControllerIcon = if not self.props.isGamepadEnabled then
                    nil
                else
                    "rbxasset://textures/ui/Controls/DesignSystem/ButtonA.png"
                v3.cancelControllerIcon = if not self.props.isGamepadEnabled then
                    nil
                else
                    "rbxasset://textures/ui/Controls/DesignSystem/ButtonB.png"

                function v3.buyItemActivated() -- Line: 1092; upvalues: self (val)
                    self.confirmButtonPressed()
                    self.emitPurchaseFlowEvent("UserInput", "Buy")
                end

                function v3.cancelPurchaseActivated() -- Line: 1096; upvalues: self (val)
                    self.cancelButtonPressed()
                    self.emitPurchaseFlowEvent("UserInput", "Cancel")
                end

                v3.isLuobu = self.state.isLuobu
                v2 = GetFFlagOpenVngTosForVngRobuxUpsell()
                    and getAppFeaturePolicies().getShowVNGTosForRobuxUpsell()
                v3.isVng = v2

                return createElement_9(ProductPurchaseRobuxUpsell, v3)
            end

            if not self.props.isUserEligibleForUnifiedPurchaseFlow then
                if DesktopUpsellExperiment.shouldShowNewModal() then
                    createElement_12 = Roact.createElement
                    v3 = {
                        screenSize = self.state.screenSize,
                        product = {
                            itemIcon = productInfo.imageUrl,
                            itemName = productInfo.name,
                            itemRobuxCost = self.props.productPrice,
                        },
                        balanceAmount = accountInfo.balance,
                    }
                    v2 = game:DefineFastFlag("BalanceNotShowingInExperimentIssueFix", false)
                        and not accountInfo.hasFailed
                    v3.balanceAmountValid = v2
                    v3.buttons = {
                        isDisabled = promptState == PromptState.PurchaseInProgress,
                        buyItemActivated = self.confirmButtonPressed,
                        buyItemControllerIcon = if not self.props.isGamepadEnabled then
                            nil
                        else
                            "rbxasset://textures/ui/Controls/DesignSystem/ButtonA.png",
                        buyItemIsDelayedInput = self.hasDelayedInput(),
                        buyItemEnableInputDelayed = self.isWindowShowAndDoneAnimating(),
                        cancelActivated = self.cancelButtonPressed,
                    }

                    return createElement_12(ProductPurchaseModal, v3)
                end

                return Roact.createElement(
                    ProductPurchase,
                    {
                        screenSize = self.state.screenSize,
                        isDisabled = promptState == PromptState.PurchaseInProgress,
                        model = self.props.humanoidModel,
                        itemIcon = productInfo.imageUrl,
                        itemName = productInfo.name,
                        itemRobuxCost = self.props.productPrice,
                        currentBalance = accountInfo.balance,
                        currentBalanceValid = not accountInfo.hasFailed,
                        testPurchase = isTestPurchase,
                        isDelayedInput = self.hasDelayedInput(),
                        enableInputDelayed = self.isWindowShowAndDoneAnimating(),
                        buyItemControllerIcon = if not self.props.isGamepadEnabled then
                            nil
                        else
                            "rbxasset://textures/ui/Controls/DesignSystem/ButtonA.png",
                        cancelControllerIcon = if not self.props.isGamepadEnabled then
                            nil
                        else
                            "rbxasset://textures/ui/Controls/DesignSystem/ButtonB.png",
                        buyItemActivated = self.confirmButtonPressed,
                        cancelPurchaseActivated = self.cancelButtonPressed,
                        isLuobu = self.state.isLuobu,
                    }
                )
            end

            productPrice = self.props.productPrice

            if not FFlagEnableUnifiedPurchaseFlowForDevSubs
                or requestType ~= RequestType.DeveloperSubscription then
                v1 = false
            else
                v1 = false

                if productInfo.displayPrice ~= nil then
                    v1 = productPrice == 0
                end
            end

            function v8()
                -- Line: 788
                -- upvalues: self (val), PromptState (upval), WindowState (upval), PurchaseClientSessionIdType (upval)
                -- upvalues: SurfaceName (upval), FFlagVIPServerPlusUpsellUsePrivateServerUpsellSurface (upval)
                -- upvalues: requestType (val), RequestType (upval), RobloxSubscriptionPurchaseApp (upval)
                -- upvalues: RobloxSubscriptionFlowCompleteReason (upval)
                -- upvalues: FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal (upval)
                -- upvalues: AppContext (upval), SurfaceContext (upval)
                self.props.setPromptState(PromptState.BlackbirdUpsellInProgress)
                self.props.setWindowState(WindowState.Suspended)

                local purchaseFlowUUID = self.props.purchaseFlowUUID
                local v1 = if not purchaseFlowUUID then
                    nil
                else
                    if purchaseFlowUUID == "" then nil else purchaseFlowUUID
                local v2 = if not v1 then
                    nil
                else
                    {
                        clientSessionIdType = PurchaseClientSessionIdType.PurchaseFlowUUID,
                        clientSessionId = v1,
                    }
                local UnifiedProductPurchaseModal = SurfaceName.UnifiedProductPurchaseModal

                if FFlagVIPServerPlusUpsellUsePrivateServerUpsellSurface
                    and requestType == RequestType.VIPServer then
                    UnifiedProductPurchaseModal = SurfaceName.PrivateServerUpsell
                end

                local initiateRobloxSubscriptionPurchase = RobloxSubscriptionPurchaseApp.initiateRobloxSubscriptionPurchase
                local v3 = {
                    onFlowComplete = function(a1)
                        -- Line: 814
                        -- upvalues: RobloxSubscriptionFlowCompleteReason (upval)
                        -- upvalues: FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal (upval)
                        -- upvalues: self (upval)
                        if a1 == RobloxSubscriptionFlowCompleteReason.UpsellPurchaseSucceeded then
                            if FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal
                                and self.props.purchaseCallbacks
                                and self.props.purchaseCallbacks.onRobloxSubscriptionUpsellSuccess then
                                self.props.purchaseCallbacks.onRobloxSubscriptionUpsellSuccess()
                            end

                            self.props.retryPurchaseAfterUpsell()

                            return
                        end

                        if a1 == RobloxSubscriptionFlowCompleteReason.UpsellDismissed
                            or a1 == RobloxSubscriptionFlowCompleteReason.UpsellPurchaseFailed then
                            self.props.completeRequest()
                            return
                        end

                        self.props.completeRequest()
                    end,
                    onBackButtonActivated = function() -- Line: 836; upvalues: self (upval), PromptState (upval), WindowState (upval)
                        self.props.setPromptState(PromptState.PromptPurchase)
                        self.props.setWindowState(WindowState.Shown)
                    end,
                }
                local v4 = if not v2 then nil else {clientSessionId = v2}

                initiateRobloxSubscriptionPurchase(
                    {showBackButton = true},
                    v3,
                    nil,
                    UnifiedProductPurchaseModal,
                    if AppContext.get() ~= AppContext.Enum.IN_APP then SurfaceContext.InGame else SurfaceContext.InApp,
                    nil,
                    v4
                )
            end

            price = if not v1 then self.props.price else nil
            v2 = deriveCartPricingView(self.props.cartPricingResponse)
            v4 = getUnifiedPurchaseModalType(requestType)
            productPrice_2 = self.props.productPrice

            if not v1 and v2 ~= nil and v4 == UnifiedPurchaseModalTypeEnum.MultiItem then
                productPrice_2 = v2.priceAfterDiscount
            end

            requestType_2 = self.props.requestType
            u604 = if not shouldShowBlackbirdUpsell(price, requestType_2, v1, if not FFlagBlackbirdUpsellGateResaleAndTimedOption then nil else self.props.productPayload) then
                nil
            else
                if not self.props.robloxSubscriptionProducts then
                    nil
                else
                    getBlackbirdUpsellBannerProductInfo(self.props.robloxSubscriptionProducts)
            onBuyItemButtonMounted = if FFlagEnableSubscriptionUpsellUnifiedPurchaseEventTelemetry then
                function(a1)
                    -- Line: 880
                    -- upvalues: self (val), FFlagEnableSubscriptionUpsellUnifiedPurchaseEventTelemetry (upval)
                    -- upvalues: u604 (val), UnifiedPurchaseEventNameEnum (upval)
                    -- upvalues: FFlagEnableBlackbirdUpsellImpressionGating (upval)
                    -- upvalues: BlackbirdUpsellImpressionTracker (upval)
                    -- types: a1: userdata?
                    self.onBuyItemButtonMounted(a1)

                    if FFlagEnableSubscriptionUpsellUnifiedPurchaseEventTelemetry and u604 then
                        self.emitUnifiedProductPurchaseFlowEvent(UnifiedPurchaseEventNameEnum.SubscriptionUpsellBannerShown)
                    end

                    if FFlagEnableBlackbirdUpsellImpressionGating and u604 then
                        BlackbirdUpsellImpressionTracker.incrementImpressionCount()
                    end
                end
            else
                if not FFlagEnableBlackbirdUpsellImpressionGating then
                    self.onBuyItemButtonMounted
                else
                    function(a1)
                        -- Line: 880
                        -- upvalues: self (val), FFlagEnableSubscriptionUpsellUnifiedPurchaseEventTelemetry (upval)
                        -- upvalues: u604 (val), UnifiedPurchaseEventNameEnum (upval)
                        -- upvalues: FFlagEnableBlackbirdUpsellImpressionGating (upval)
                        -- upvalues: BlackbirdUpsellImpressionTracker (upval)
                        -- types: a1: userdata?
                        self.onBuyItemButtonMounted(a1)

                        if FFlagEnableSubscriptionUpsellUnifiedPurchaseEventTelemetry and u604 then
                            self.emitUnifiedProductPurchaseFlowEvent(UnifiedPurchaseEventNameEnum.SubscriptionUpsellBannerShown)
                        end

                        if FFlagEnableBlackbirdUpsellImpressionGating and u604 then
                            BlackbirdUpsellImpressionTracker.incrementImpressionCount()
                        end
                    end

            function v5(a1, a2)
                -- Line: 895
                -- upvalues: self (val), RequestType (upval)
                -- types: a1: boolean, a2: table?
                if a2 == nil then
                    return
                end

                local requestType = self.props.requestType

                if requestType ~= RequestType.GamePass and requestType ~= RequestType.Product then
                    self.props.fetchCartPricing(a2)
                    return
                end

                self.props.fetchInGameItemCartPricing(a2)
            end

            if FFlagAddCenterDialogForUnifiedPurchaseModal
                and AppContext.get() == AppContext.Enum.IN_APP then
                createElement_10 = Roact.createElement
                v6 = {
                    product = {
                        itemIcon = productInfo.imageUrl,
                        itemName = productInfo.name,
                        itemRobuxCost = if not v1 then productPrice_2 else nil,
                        itemDisplayPrice = if not v1 then nil else productInfo.displayPrice,
                        itemPrice = price,
                        model = self.props.humanoidModel,
                    },
                }
                v6.subtitleView = if not FFlagPurchasePromptSubtitleForTimedOptions then
                    nil
                else
                    self.props.subtitleView
                v7 = {buyItemActivated = self.confirmButtonPressed}
                buyButtonUsesFoundationInputDelay = self.isWindowShowAndDoneAnimating()
                    and self.buyButtonUsesFoundationInputDelay
                        and not (FFlagSkipBuyDelayForExperienceShop and self.isFromShopSkip())
                v7.buyItemEnableInputDelayed = buyButtonUsesFoundationInputDelay
                v7.cancelActivated = self.cancelButtonPressed
                v7.isDisabled = promptState == PromptState.PurchaseInProgress
                v6.buttons = v7
                v6.postPurchaseActions = self.props.postPurchaseActions
                v6.setPostPurchaseActions = self.props.setPostPurchaseActions
                v6.onBuyItemButtonMounted = onBuyItemButtonMounted
                v6.purchaseModalType = getUnifiedPurchaseModalType(self.props.requestType)
                v6.robuxBalanceAmount = accountInfo.balance
                v6.isTestPurchase = isTestPurchase
                v6.isLoading = if not FFlagUnifiedPurchaseAddSkeleton then
                    nil
                else
                    promptState == PromptState.InitializingPurchase
                v6.isCartPricingLoading = self.props.isCartPricingLoading
                v6.onBlackbirdUpsellActivated = v8
                v6.BlackbirdUpsellBannerProductInfo = u604
                v6.cartPricingResponse = self.props.cartPricingResponse
                v6.onCartOfferAppliedChanged = v5

                return createElement_10(UnifiedProductPurchaseModalV2, v6)
            end

            createElement_11 = Roact.createElement
            v6 = {}
            v6.product = {
                itemIcon = productInfo.imageUrl,
                itemName = productInfo.name,
                itemRobuxCost = if not v1 then self.props.productPrice else nil,
                itemDisplayPrice = if not v1 then nil else productInfo.displayPrice,
                itemPrice = price,
                model = self.props.humanoidModel,
            }
            v7 = {buyItemActivated = self.confirmButtonPressed}
            buyButtonUsesFoundationInputDelay_2 = self.isWindowShowAndDoneAnimating()
                and self.buyButtonUsesFoundationInputDelay
                    and not (FFlagSkipBuyDelayForExperienceShop and self.isFromShopSkip())
            v7.buyItemEnableInputDelayed = buyButtonUsesFoundationInputDelay_2
            v7.cancelActivated = self.cancelButtonPressed
            v7.isDisabled = promptState == PromptState.PurchaseInProgress
            v6.buttons = v7
            v6.postPurchaseActions = self.props.postPurchaseActions
            v6.setPostPurchaseActions = self.props.setPostPurchaseActions
            v6.onBuyItemButtonMounted = onBuyItemButtonMounted
            v6.purchaseModalType = getUnifiedPurchaseModalType(self.props.requestType)
            v6.robuxBalanceAmount = accountInfo.balance
            v6.isTestPurchase = isTestPurchase
            v6.isMonthlyPrice = if not FFlagLuaAppsEnablePromptVIPServerPurchase then
                nil
            else
                productInfo.isMonthlyPrice
            v6.isFreeWithRobloxPlus = if not FFlagLuaAppsEnablePromptVIPServerPurchase then
                nil
            else
                productInfo.isFreeWithRobloxPlus
            v6.isCartPricingLoading = self.props.isCartPricingLoading
            v6.onBlackbirdUpsellActivated = v8
            v6.BlackbirdUpsellBannerProductInfo = u604
            v6.cartPricingResponse = self.props.cartPricingResponse
            v6.onCartOfferAppliedChanged = v5
            v6.hideUserRobuxBalance = v1
                or (if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
                    nil
                else
                    self.props.purchaseAnalyticsMetadata
                        and self.props.purchaseAnalyticsMetadata.surface
                            == ProductPurchaseSurface.Catalog)

            return createElement_11(UnifiedProductPurchaseModal, v6)
        end
    end

    return nil
end

function v1.render(a1)
    -- Line: 1234
    -- upvalues: FFlagSetMenuOnPurchasePrompt (val), GuiService (val), Roact (val), Animator_2 (val), WindowState (val)
    -- upvalues: RequestType (val), PromptState (val), PublishAssetAnalytics (val), ExternalEventConnection (val)
    -- upvalues: CoreGui (val)
    local promptState = a1.props.promptState
    local v1 = a1:determinePrompt()

    if FFlagSetMenuOnPurchasePrompt then
        if v1 ~= nil then
            a1.menuOpenedBySelf = true
        end

        GuiService:SetMenuIsOpen(v1 ~= nil, "ProductPurchaseContainer")
    end

    local createElement = Roact.createElement
    local v2 = {Size = UDim2.new(1, 0, 1, 0)}
    v2[Roact.Change.AbsoluteSize] = a1.changeScreenSize
    v2.BackgroundTransparency = 1
    local v3 = {}
    local createElement_2 = Roact.createElement
    local v4 = {
        shouldShow = a1.props.windowState == WindowState.Shown,
        onShown = function()
            -- Line: 1252
            -- upvalues: a1 (val), RequestType (upval), promptState (val), PromptState (upval)
            -- upvalues: PublishAssetAnalytics (upval)
            if a1.props.requestType == RequestType.AvatarCreationFee
                and promptState == PromptState.PromptPurchase then
                PublishAssetAnalytics.sendPageLoad(PublishAssetAnalytics.Section.BuyItemModal)
            end

            a1:setState({isAnimating = false, doneAnimatingTime = os.clock()})
        end,
        onHidden = function() -- Line: 1264; upvalues: a1 (val)
            a1:setState({})
        end,
        skipAnimation = a1.props.isUserEligibleForUnifiedPurchaseFlow,
    }
    v4[Roact.Ref] = a1.animatorRef
    local v5 = {Prompt = v1}
    local v6 = v1 ~= nil
        and Roact.createElement(
            "ImageButton",
            {BackgroundTransparency = 0, Modal = true, Size = UDim2.new(0, 0, 0, 0)}
        )
        or nil
    v5.ModalFix = v6
    v3.Animator = createElement_2(Animator_2, v4, v5)
    v3.OnCoreGuiMenuOpened = Roact.createElement(
        ExternalEventConnection,
        {
            event = GuiService.MenuOpened,
            callback = function() -- Line: 1283; upvalues: FFlagSetMenuOnPurchasePrompt (upval), a1 (val)
                if FFlagSetMenuOnPurchasePrompt and a1.menuOpenedBySelf then
                    a1.menuOpenedBySelf = false
                    return
                end

                if a1.props.hideWindow then
                    a1.props.hideWindow()
                end
            end,
        }
    )
    v3.OnUserGuiRenderingChanged = Roact.createElement(
        ExternalEventConnection,
        {
            event = CoreGui.UserGuiRenderingChanged,
            callback = function(a1_2, a2) -- Line: 1295; upvalues: a1 (val)
                if not a1_2 or not a2 then
                    a1.props.hideWindow()
                end
            end,
        }
    )

    return createElement("Frame", v2, v3)
end

return (connectToStore(
    function(a1)
        -- Line: 1305
        -- upvalues: isMockingPurchases (val), SelectedRobuxPackage (val), selectProductPrice (val), selectPrice (val)
        -- upvalues: FFlagPurchasePromptSubtitleForTimedOptions (val), FFlagPurchaseModalTimedOptionExtension (val)
        -- upvalues: FFlagBlackbirdUpsellGateResaleAndTimedOption (val), FFlagSkipBuyDelayForExperienceShop (val)
        -- upvalues: selectCartPricingResponse (val), selectIsCartPricingFetching (val)
        local v1 = isMockingPurchases(a1.promptRequest.requestType)
        local DesktopUpsellExpVariant = if not a1.abVariations then
            nil
        else
            a1.abVariations.DesktopUpsellExpVariant
        local v2 = {
            purchaseFlowUUID = a1.purchaseFlowUUID,
            purchaseFlow = a1.purchaseFlow,
            promptState = a1.promptState,
            requestType = a1.promptRequest.requestType,
            humanoidModel = a1.promptRequest.humanoidModel,
            expectedPrice = a1.promptRequest.expectedPrice,
            windowState = a1.windowState,
            purchaseError = a1.purchaseError,
            economicRestrictionError = a1.economicRestrictionError,
            productInfo = a1.productInfo,
            accountInfo = a1.accountInfo,
            robuxPurchaseAmount = SelectedRobuxPackage.getRobuxPurchaseAmount(a1),
            robuxAmountBeforeBonus = SelectedRobuxPackage.getRobuxAmountBeforeBonus(a1),
            robuxPurchaseCost = SelectedRobuxPackage.getPrice(a1),
            isTestPurchase = v1,
            isGamepadEnabled = a1.gamepadEnabled,
            desktopUpsellExpVariant = DesktopUpsellExpVariant,
            postPurchaseActions = a1.postPurchaseActions,
            purchaseCallbacks = a1.purchaseCallbacks,
            isUserEligibleForUnifiedPurchaseFlow = a1.isUserEligibleForUnifiedPurchaseFlow,
            purchaseAnalyticsMetadata = a1.purchaseAnalyticsMetadata,
            productPrice = selectProductPrice(a1),
        }
        v2.price = if not selectPrice then nil else selectPrice(a1)
        v2.timedOptionDays = if not FFlagPurchasePromptSubtitleForTimedOptions then
            nil
        else
            if not a1.productPayload then nil else a1.productPayload.timedOptionDays
        v2.completionMessage = if not FFlagPurchaseModalTimedOptionExtension then
            nil
        else
            if not a1.purchaseOptions then nil else a1.purchaseOptions.completionMessage
        v2.launchAfterPurchaseRootPlaceId = if not a1.purchaseOptions then
            nil
        else
            if a1.purchaseOptions.launchAfterPurchaseRootPlaceId == nil then
                nil
            else
                if a1.purchaseOptions.launchAfterPurchaseRootPlaceId == "" then
                    nil
                else
                    a1.purchaseOptions.launchAfterPurchaseRootPlaceId
        v2.robloxSubscriptionProducts = a1.robloxSubscriptionProducts
        v2.productPayload = if FFlagBlackbirdUpsellGateResaleAndTimedOption then
            a1.productPayload
        else
            if not FFlagSkipBuyDelayForExperienceShop then nil else a1.productPayload
        v2.cartPricingResponse = selectCartPricingResponse(a1)
        v2.isCartPricingLoading = selectIsCartPricingFetching(a1)

        return v2
    end,
    function(a1)
        -- Line: 1354
        -- upvalues: SetPurchaseFlowUUID (val), purchaseItem (val), completePurchase (val), launchRobuxUpsell (val)
        -- upvalues: openSecuritySettings (val), initiateUserPurchaseSettingsPrecheck (val), hideWindow (val)
        -- upvalues: retryPurchaseAfterUpsell (val), SetWindowState (val)
        -- upvalues: FFlagAddCursorProviderToPurchasePromptApp (val), GuiService (val), completeRequest (val)
        -- upvalues: sendEvent (val), SetPostPurchaseActions (val), SetPromptState (val), fetchCartPricing (val)
        -- upvalues: fetchInGameItemCartPricing (val)
        return {
            setPurchaseFlowUUID = function(a1_2) -- Line: 1356; upvalues: a1 (val), SetPurchaseFlowUUID (upval)
                a1(SetPurchaseFlowUUID(a1_2))
            end,
            onBuy = function() -- Line: 1359; upvalues: a1 (val), purchaseItem (upval)
                a1(purchaseItem())
            end,
            completePurchase = function() -- Line: 1362; upvalues: a1 (val), completePurchase (upval)
                a1(completePurchase())
            end,
            onScaryModalConfirm = function() -- Line: 1365; upvalues: a1 (val), launchRobuxUpsell (upval)
                a1(launchRobuxUpsell())
            end,
            onOpenSecuritySettings = function(a1_2) -- Line: 1368; upvalues: a1 (val), openSecuritySettings (upval); types: a1_2: string?
                if a1_2 then
                    a1(openSecuritySettings(a1_2))
                    return
                end

                a1(openSecuritySettings())
            end,
            onRobuxUpsell = function() -- Line: 1375; upvalues: a1 (val), initiateUserPurchaseSettingsPrecheck (upval)
                a1(initiateUserPurchaseSettingsPrecheck())
            end,
            hideWindow = function() -- Line: 1378; upvalues: a1 (val), hideWindow (upval)
                a1(hideWindow())
            end,
            retryPurchaseAfterUpsell = function() -- Line: 1381; upvalues: a1 (val), retryPurchaseAfterUpsell (upval)
                a1(retryPurchaseAfterUpsell())
            end,
            setWindowState = function(a1_2) -- Line: 1384; upvalues: a1 (val), SetWindowState (upval)
                a1(SetWindowState(a1_2))
            end,
            completeRequest = function()
                -- Line: 1387
                -- upvalues: FFlagAddCursorProviderToPurchasePromptApp (upval), GuiService (upval), a1 (val)
                -- upvalues: completeRequest (upval)
                if FFlagAddCursorProviderToPurchasePromptApp then
                    GuiService.SelectedCoreObject = nil
                end

                a1(completeRequest())
            end,
            onAnalyticEvent = function(a1_2, a2) -- Line: 1393; upvalues: a1 (val), sendEvent (upval)
                a1(sendEvent(a1_2, a2))
            end,
            setPostPurchaseActions = function(a1_2) -- Line: 1396; upvalues: a1 (val), SetPostPurchaseActions (upval)
                a1(SetPostPurchaseActions(a1_2))
            end,
            setPromptState = function(a1_2) -- Line: 1399; upvalues: a1 (val), SetPromptState (upval)
                a1(SetPromptState(a1_2))
            end,
            fetchCartPricing = function(a1_2) -- Line: 1402; upvalues: a1 (val), fetchCartPricing (upval); types: a1_2: table?
                a1(fetchCartPricing(a1_2))
            end,
            fetchInGameItemCartPricing = function(a1_2)
                -- Line: 1405
                -- upvalues: a1 (val), fetchInGameItemCartPricing (upval)
                -- types: a1_2: table?
                a1(fetchInGameItemCartPricing(a1_2))
            end,
        }
    end
)(v1))