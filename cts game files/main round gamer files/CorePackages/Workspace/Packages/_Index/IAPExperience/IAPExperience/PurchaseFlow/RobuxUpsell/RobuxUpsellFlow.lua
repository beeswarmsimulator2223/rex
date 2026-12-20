-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.PurchaseFlow.RobuxUpsell.RobuxUpsellFlow
-- Decompile time: 33.43 ms

local HttpService = game:GetService("HttpService")
local ContextActionService = game:GetService("ContextActionService")
local Parent_3 = script.Parent
local Parent = Parent_3.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local RobuxUpsellFlowState = require(Parent_3.RobuxUpsellFlowState)

require(Parent.Enums.VirtualItemBadgeType)

local Animator = require(Parent.Generic.Animator)
local Constants = require(Parent.Generic.Constants)
local LoadingOverlay = require(Parent.Generic.LoadingOverlay)
local LoadingOverlayState = require(Parent.Generic.LoadingOverlayState)
local PurchaseErrorPrompt = require(Parent.Generic.PurchaseErrorPrompt)
local PurchaseErrorType = require(Parent.Enums.PurchaseErrorType)
local U13ConfirmPrompt = require(Parent.Generic.U13ConfirmPrompt)
local TwoStepReqPrompt = require(Parent.Generic.TwoStepReqPrompt)
local InsufficientRobuxPrompt = require(Parent.Generic.InsufficientRobuxPrompt)
local InsufficientRobuxProductPrompt = require(Parent.ProductPurchaseRobuxUpsell.InsufficientRobuxProductPrompt)
local LeaveRobloxPrompt = require(Parent.Generic.LeaveRobloxPrompt)
local RobuxUpsellSuccessPrompt = require(Parent.ProductPurchaseRobuxUpsell.RobuxUpsellSuccessPrompt)
local RobuxUpsellPrompt = require(Parent.ProductPurchaseRobuxUpsell.RobuxUpsellPrompt)
local RobuxUpsellModal = require(Parent.ProductPurchaseRobuxUpsell.v2.RobuxUpsellModal)
local RobuxUpsellModalMultiplePackage = require(Parent.ProductPurchaseRobuxUpsell.v2.RobuxUpsellModalMultiplePackage)
local RobuxUpsellModalTooExpensive = require(Parent.ProductPurchaseRobuxUpsell.v2.RobuxUpsellModalTooExpensive)
local RobuxUpsellModalTooExpensiveFallback = require(Parent.ProductPurchaseRobuxUpsell.v2.RobuxUpsellModalTooExpensiveFallback)
local UnifiedRobuxUpsellModal = require(Parent.ProductPurchaseRobuxUpsell.v3.UnifiedRobuxUpsellModal)
local UnifiedRobuxUpsellModalTooExpensive = require(Parent.ProductPurchaseRobuxUpsell.v3.UnifiedRobuxUpsellModalTooExpensive)
local PurchasePromptLite = require(Parent_2.PurchasePromptLite)
local getTTIEventName = PurchasePromptLite.getTTIEventName
local TimeToInteractiveTracker = require(Parent_2.TimeToInteractiveTracker).TimeToInteractiveTracker
local ProductPurchaseSurface = PurchasePromptLite.Enums.ProductPurchaseSurface
local getModalShownEventData = require(Parent.Utility.getModalShownEventData)
local getUserInputEventData = require(Parent.Utility.getUserInputEventData)
local shouldShowNewUpsellModalExperiment = require(Parent.Utility.Experiments.shouldShowNewUpsellModalExperiment)
local overlayInGameMenu = require(Parent.Utility.overlayInGameMenu)
local DesktopUpsellExperiment = require(Parent.Utility.Experiments.DesktopUpsellExperiment)
local getEnableCentralOverlayForUpsellPrompt = require(Parent.Flags.getEnableCentralOverlayForUpsellPrompt)
local getAppContext = require(Parent.Utility.getAppContext)
local FFlagMobilePopularItemBadgingExperimentEnabled = require(Parent.Flags.FFlagMobilePopularItemBadgingExperimentEnabled)
local UnifiedPurchaseCompletionModalV2 = require(Parent.Generic.UnifiedPurchaseCompletionModalV2)
local v1 = Roact.Component:extend(script.Name)
local default = require(Parent_2.LoggingProtocol).default
local InGameRobuxUpsellEvent = require(Parent_3.Events.InGameRobuxUpsellEvent)
local Players = game:GetService("Players")
local IntervalPerformanceTracker = require(Parent_2.IntervalPerformanceTracker).IntervalPerformanceTracker
local VerifiedParentalConsentDialog = (require(Parent_2.VerifiedParentalConsentDialog)).VerifiedParentalConsentDialog
local UnifiedRobuxUpsellModalV2 = require(Parent.ProductPurchaseRobuxUpsell.v4.UnifiedRobuxUpsellModalV2)
local UnifiedRobuxUpsellModalTooExpensiveV2 = require(Parent.ProductPurchaseRobuxUpsell.v4.UnifiedRobuxUpsellModalTooExpensiveV2)

require(Parent.ProductPurchase.v4.cartPricingResponseLineItem)

local UnifiedPurchaseModalTypeEnum = require(Parent.Enums.UnifiedPurchaseModalTypeEnum)
local UnifiedPurchaseCompletionModal = require(Parent.Generic.UnifiedPurchaseCompletionModal)
local FFlagUnifiedPurchaseFlowMarketplaceUIImprovements = require(Parent_2.SharedFlags).FFlagUnifiedPurchaseFlowMarketplaceUIImprovements
local FFlagLuaAppsEnablePromptVIPServerPurchase = require(Parent_2.SharedFlags).FFlagLuaAppsEnablePromptVIPServerPurchase
local FFlagAddPerformanceMetricsToUnifiedPurchaseModal = require(Parent_2.SharedFlags).FFlagAddPerformanceMetricsToUnifiedPurchaseModal
local FIntLegacyPurchaseFPSTrackingTimeout = require(Parent_2.SharedFlags).FIntLegacyPurchaseFPSTrackingTimeout
local FIntTTIUnifiedPurchaseSamplingRate = require(Parent_2.SharedFlags).FIntTTIUnifiedPurchaseSamplingRate
local FFlagAddCenterDialogForUnifiedPurchaseModal = require(Parent_2.SharedFlags).FFlagAddCenterDialogForUnifiedPurchaseModal
local FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint = require(Parent.Flags.FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint)

game:DefineFastFlag("DisableNonSchematizedInGameRobuxUpsellEvent", false)

local u244 = game:DefineFastFlag("FixUnifiedUpsellCompletionModal", false)
require(Parent.ProductPurchase.PricingTypes)
require(Parent.ProductPurchase.v3.UnifiedProductPurchaseModalTypes)
require(Parent.Api.PaymentsGateway.GetUpsellSuggestionsTypes)

function v1.init(a1) -- Line: 185; upvalues: HttpService (val)
    local props = a1.props
    local v1 = {enableInputDelayed = false}
    local analyticId = if not props.analyticId then
        HttpService:GenerateGUID(false)
    else
        props.analyticId
    v1.analyticId = analyticId
    v1.isDelayedInput = props.isDelayedInput
    a1.state = v1

    function a1.closeModal() -- Line: 195; upvalues: a1 (val)
        local props = a1.props
        a1:reportUserInput("Cancel")
        props.cancelPurchase()
        a1:closeCentralOverlay()
        a1:UnbindActions()
    end
end

function v1.didMount(a1)
    -- Line: 205
    -- upvalues: FFlagAddPerformanceMetricsToUnifiedPurchaseModal (val), IntervalPerformanceTracker (val)
    -- upvalues: FIntLegacyPurchaseFPSTrackingTimeout (val), getTTIEventName (val), ProductPurchaseSurface (val)
    -- upvalues: TimeToInteractiveTracker (val), FIntTTIUnifiedPurchaseSamplingRate (val)
    if FFlagAddPerformanceMetricsToUnifiedPurchaseModal then
        local props = a1.props or {}

        if props.eventPrefix == "UACatalog" then
            IntervalPerformanceTracker:startTracking("PurchaseModal_RobuxUpsellModalShown_Catalog", FIntLegacyPurchaseFPSTrackingTimeout, nil, true, true)
            IntervalPerformanceTracker:startTracking("PurchaseModal_LegacyFlowRobuxUpsellModalShown_Catalog", FIntLegacyPurchaseFPSTrackingTimeout, nil, true, true)

            TimeToInteractiveTracker.trackEnd(
                getTTIEventName(ProductPurchaseSurface.Catalog),
                {samplingRateOverride = FIntTTIUnifiedPurchaseSamplingRate}
            )
        end
    end
end

function v1.didUpdate(a1, a2, a3) -- Line: 234; types: a1: table, a2: table, a3: table
    local props = a1.props

    if a2.purchaseState ~= props.purchaseState then
        a1:reportModalShown()
        a1:dispatchCentralOverlayAndRenderModal(props)
    end
end

function v1:UnbindActions()
    -- Line: 243
    -- upvalues: getEnableCentralOverlayForUpsellPrompt (val), ContextActionService (val), Constants (val)
    if getEnableCentralOverlayForUpsellPrompt() and self.props.dispatchCentralOverlay then
        ContextActionService:UnbindAction(Constants.CLOSE_MODAL_ACTION)
    end
end

function v1:BindCancelAction()
    -- Line: 249
    -- upvalues: getEnableCentralOverlayForUpsellPrompt (val), ContextActionService (val), Constants (val)
    if getEnableCentralOverlayForUpsellPrompt() and self.props.dispatchCentralOverlay then
        ContextActionService:BindAction(Constants.CLOSE_MODAL_ACTION, self.closeModal, false, Enum.KeyCode.ButtonB, Enum.KeyCode.Escape)
    end
end

function v1:closeCentralOverlay() -- Line: 265; upvalues: getEnableCentralOverlayForUpsellPrompt (val)
    local props = self.props

    if getEnableCentralOverlayForUpsellPrompt() and props.dispatchCentralOverlay then
        props.dispatchCentralOverlay()
    end
end

function v1:constructRobuxUpsellPromptAnimatorObj()
    -- Line: 273
    -- upvalues: RobuxUpsellFlowState (val), FFlagAddCenterDialogForUnifiedPurchaseModal (val), getAppContext (val)
    -- upvalues: Roact (val), UnifiedRobuxUpsellModalV2 (val), FFlagUnifiedPurchaseFlowMarketplaceUIImprovements (val)
    -- upvalues: FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint (val), UnifiedRobuxUpsellModal (val)
    -- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (val), overlayInGameMenu (val)
    -- upvalues: RobuxUpsellModalMultiplePackage (val), shouldShowNewUpsellModalExperiment (val)
    -- upvalues: DesktopUpsellExperiment (val), RobuxUpsellModal (val), RobuxUpsellPrompt (val)
    -- upvalues: FFlagMobilePopularItemBadgingExperimentEnabled (val)
    local props = self.props
    local state = self.state

    self:BindCancelAction()

    local v1 = {shouldAnimate = props.shouldAnimate}
    v1.shouldShow = props.purchaseState == RobuxUpsellFlowState.PurchaseModal
    v1.skipAnimation = props.useUnifiedProductPurchaseModal
    v1.onShown = props.isDelayedInput
        and function() -- Line: 285; upvalues: self (val), props (val)
            self:setState({enableInputDelayed = true})

            delay(
                3,
                function() -- Line: 289; upvalues: self (upval), props (upval)
                    self:setState({isDelayedInput = false, enableInputDelayed = false})

                    if props.onDelayedInputComplete then
                        props.onDelayedInputComplete()
                    end
                end
            )
        end
        or nil
    v1.onHidden = props.isDelayedInput
        and function() -- Line: 299; upvalues: self (val), props (val)
            self:setState({enableInputDelayed = false, isDelayedInput = props.isDelayedInput})
        end
        or nil

    function v1.renderChildren()
        -- Line: 305
        -- upvalues: props (val), FFlagAddCenterDialogForUnifiedPurchaseModal (upval), getAppContext (upval)
        -- upvalues: Roact (upval), UnifiedRobuxUpsellModalV2 (upval)
        -- upvalues: FFlagUnifiedPurchaseFlowMarketplaceUIImprovements (upval)
        -- upvalues: FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint (upval), self (val), state (val)
        -- upvalues: UnifiedRobuxUpsellModal (upval), FFlagLuaAppsEnablePromptVIPServerPurchase (upval)
        -- upvalues: overlayInGameMenu (upval), RobuxUpsellModalMultiplePackage (upval)
        -- upvalues: shouldShowNewUpsellModalExperiment (upval), DesktopUpsellExperiment (upval)
        -- upvalues: RobuxUpsellModal (upval), RobuxUpsellPrompt (upval)
        -- upvalues: FFlagMobilePopularItemBadgingExperimentEnabled (upval)
        local v1, v2, v3

        if not props.useUnifiedProductPurchaseModal then
            if props.useUpsellSuggestions then
                return overlayInGameMenu(
                    Roact.createElement(
                        RobuxUpsellModalMultiplePackage,
                        {
                            product = {
                                model = props.model,
                                itemIcon = props.itemIcon,
                                itemName = props.itemName,
                                itemRobuxCost = props.itemRobuxCost,
                                badgeType = props.virtualItemBadgeType,
                            },
                            userBalance = props.beforeRobuxBalance,
                            upsellSuggestions = props.upsellSuggestions,
                            selectedUpsellIndex = props.selectedUpsellIndex,
                            onUpsellSuggestionsSelected = props.onUpsellSuggestionsSelected,
                            buttons = {
                                buyItemActivated = function() -- Line: 428; upvalues: self (upval), props (upval)
                                    self:reportUserInput("Buy")
                                    props.purchaseRobux()
                                    self:closeCentralOverlay()
                                end,
                                buyItemControllerIcon = props.acceptControllerIcon,
                                buyItemisDelayedInput = state.isDelayedInput,
                                buyItemEnableInputDelayed = state.enableInputDelayed,
                                cancelPurchaseActivated = function() -- Line: 438; upvalues: self (upval), props (upval)
                                    self:reportUserInput("Cancel")
                                    props.cancelPurchase()
                                    self:closeCentralOverlay()
                                end,
                                cancelControllerIcon = props.cancelControllerIcon,
                            },
                            isQuest = props.isQuest,
                            isVng = props.isVng,
                            screenSize = props.screenSize,
                        }
                    )
                )
            end

            if not shouldShowNewUpsellModalExperiment()
                and not DesktopUpsellExperiment.shouldShowNewModal() then
                local createElement_4 = Roact.createElement
                v1 = RobuxUpsellPrompt
                v2 = {
                    screenSize = props.screenSize,
                    isDelayedInput = state.isDelayedInput,
                    enableInputDelayed = state.enableInputDelayed,
                    model = props.model,
                    itemIcon = props.itemIcon,
                    itemName = props.itemName,
                    itemRobuxCost = props.itemRobuxCost,
                    robuxPurchaseAmount = props.iapRobuxAmount,
                    robuxPurchaseAmountBeforeBonus = props.iapRobuxAmountBeforeBonus,
                    balanceAmount = props.beforeRobuxBalance,
                    buyItemControllerIcon = props.acceptControllerIcon,
                    cancelControllerIcon = props.cancelControllerIcon,
                }
                v3 = FFlagMobilePopularItemBadgingExperimentEnabled and tostring(props.itemProductId)
                    or nil
                v2.itemProductId = v3

                function v2.buyItemActivated() -- Line: 511; upvalues: self (upval), props (upval)
                    self:reportUserInput("Buy")
                    props.purchaseRobux()
                    self:closeCentralOverlay()
                end

                function v2.cancelPurchaseActivated() -- Line: 516; upvalues: self (upval), props (upval)
                    self:reportUserInput("Cancel")
                    props.cancelPurchase()
                    self:closeCentralOverlay()
                end

                v2.termsOfUseActivated = props.showTermsOfUse
                    and function() -- Line: 521; upvalues: self (upval), props (upval)
                        self:reportUserInput("TermsOfService")
                        props.showTermsOfUse()
                    end
                    or nil
                v2.isQuest = self.props.isQuest
                v2.isVng = self.props.isVng

                return createElement_4(v1, v2)
            end

            local v4 = overlayInGameMenu
            local createElement_5 = Roact.createElement
            v2 = RobuxUpsellModal
            v3 = {}
            v3.product = {
                model = props.model,
                itemIcon = props.itemIcon,
                itemName = props.itemName,
                itemRobuxCost = props.itemRobuxCost,
                badgeType = props.virtualItemBadgeType,
            }
            v3.upsell = {
                balanceAmount = props.beforeRobuxBalance,
                robuxPurchaseAmount = props.iapRobuxAmount,
                robuxPurchaseCost = props.iapCostStr,
                robuxPurchaseAmountBeforeBonus = props.iapRobuxAmountBeforeBonus,
            }
            v3.buttons = {
                buyItemActivated = function() -- Line: 466; upvalues: self (upval), props (upval)
                    self:reportUserInput("Buy")
                    props.purchaseRobux()
                    self:closeCentralOverlay()
                end,
                buyItemControllerIcon = props.acceptControllerIcon,
                buyItemisDelayedInput = state.isDelayedInput,
                buyItemEnableInputDelayed = state.enableInputDelayed,
                cancelPurchaseActivated = function() -- Line: 476; upvalues: self (upval), props (upval)
                    self:reportUserInput("Cancel")
                    props.cancelPurchase()
                    self:closeCentralOverlay()
                end,
                cancelControllerIcon = props.cancelControllerIcon,
                opensBuyRobuxPage = DesktopUpsellExperiment.getVariant()
                    == DesktopUpsellExperiment.variants.OpenRobuxStore,
            }
            v3.isQuest = props.isQuest
            v3.isVng = props.isVng
            v3.termsOfUseActivated = props.showTermsOfUse
                and function() -- Line: 487; upvalues: self (upval), props (upval)
                    self:reportUserInput("TermsOfService")
                    props.showTermsOfUse()
                end
                or nil
            v3.screenSize = props.screenSize

            return v4(createElement_5(v2, v3))
        end

        if FFlagAddCenterDialogForUnifiedPurchaseModal and getAppContext() == "UA" then
            local createElement = Roact.createElement
            v1 = UnifiedRobuxUpsellModalV2
            v2 = {
                product = {
                    model = props.model,
                    itemIcon = props.itemIcon,
                    itemName = props.itemName,
                    itemRobuxCost = props.itemRobuxCost,
                    badgeType = props.virtualItemBadgeType,
                    itemPrice = props.virtualItemPrice,
                },
                userBalance = props.beforeRobuxBalance,
                upsellSuggestions = props.upsellSuggestions,
                selectedUpsellIndex = props.selectedUpsellIndex,
                onUpsellSuggestionsSelected = props.onUpsellSuggestionsSelected,
                purchaseModalType = props.unifiedProductPurchaseModalType,
                onBuyItemButtonMounted = props.onBuyItemButtonMounted,
            }
            v2.hideUserRobuxBalance = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
                nil
            else
                props.hideUserRobuxBalance
            v2.isMarketplacePurchase = if not FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then
                nil
            else
                props.isMarketplacePurchase
            v2.cartPricingResponse = props.cartPricingResponse
            v2.collectibleItemId = props.collectibleItemId
            v2.isCartPricingLoading = props.isCartPricingLoading
            v2.onCartOfferAppliedChanged = props.onCartOfferAppliedChanged
            v2.postPurchaseActions = props.postPurchaseActions
            v2.setPostPurchaseActions = props.setPostPurchaseActions
            v2.onRobloxPlusButtonActivated = props.onRobloxPlusButtonActivated
            v2.robloxPlusDiscountPercentage = props.robloxPlusDiscountPercentage
            v3 = {
                buyItemActivated = function() -- Line: 338; upvalues: self (upval), props (upval)
                    self:reportUserInput("Buy")
                    props.purchaseRobux()
                    self:closeCentralOverlay()
                end,
                buyItemControllerIcon = props.acceptControllerIcon,
                buyItemisDelayedInput = state.isDelayedInput,
            }
            local enableInputDelayed = state.enableInputDelayed and getAppContext() == "IN_EXPERIENCE"
            v3.buyItemEnableInputDelayed = enableInputDelayed

            function v3.cancelPurchaseActivated() -- Line: 346; upvalues: self (upval), props (upval)
                self:reportUserInput("Cancel")
                props.cancelPurchase()
                self:closeCentralOverlay()
            end

            v3.cancelControllerIcon = props.cancelControllerIcon
            v2.buttons = v3
            v2.termsOfUseActivated = props.showTermsOfUse
                and function() -- Line: 353; upvalues: self (upval), props (upval)
                    self:reportUserInput("TermsOfService")
                    props.showTermsOfUse()
                    props.flowComplete()
                end
                or nil
            v2.screenSize = props.screenSize

            return createElement(v1, v2)
        end

        local createElement_2 = Roact.createElement
        v1 = UnifiedRobuxUpsellModal
        v2 = {}
        v2.product = {
            model = props.model,
            itemIcon = props.itemIcon,
            itemName = props.itemName,
            itemRobuxCost = props.itemRobuxCost,
            badgeType = props.virtualItemBadgeType,
            itemPrice = props.virtualItemPrice,
        }
        v2.userBalance = props.beforeRobuxBalance
        v2.upsellSuggestions = props.upsellSuggestions
        v2.selectedUpsellIndex = props.selectedUpsellIndex
        v2.onUpsellSuggestionsSelected = props.onUpsellSuggestionsSelected
        v2.purchaseModalType = props.unifiedProductPurchaseModalType
        v2.onBuyItemButtonMounted = props.onBuyItemButtonMounted
        v2.hideUserRobuxBalance = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
            nil
        else
            props.hideUserRobuxBalance
        v2.isMarketplacePurchase = if not FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then
            nil
        else
            props.isMarketplacePurchase
        v2.cartPricingResponse = props.cartPricingResponse
        v2.isCartPricingLoading = props.isCartPricingLoading
        v2.onCartOfferAppliedChanged = props.onCartOfferAppliedChanged
        v2.onRobloxPlusButtonActivated = props.onRobloxPlusButtonActivated
        v2.robloxPlusDiscountPercentage = props.robloxPlusDiscountPercentage
        v2.isMonthlyPrice = if not FFlagLuaAppsEnablePromptVIPServerPurchase then
            nil
        else
            props.isMonthlyPrice
        v3 = {
            buyItemActivated = function() -- Line: 389; upvalues: self (upval), props (upval)
                self:reportUserInput("Buy")
                props.purchaseRobux()
                self:closeCentralOverlay()
            end,
            buyItemControllerIcon = props.acceptControllerIcon,
            buyItemisDelayedInput = state.isDelayedInput,
        }
        local enableInputDelayed_2 = state.enableInputDelayed and getAppContext() == "IN_EXPERIENCE"
        v3.buyItemEnableInputDelayed = enableInputDelayed_2

        function v3.cancelPurchaseActivated() -- Line: 399; upvalues: self (upval), props (upval)
            self:reportUserInput("Cancel")
            props.cancelPurchase()
            self:closeCentralOverlay()
        end

        v3.cancelControllerIcon = props.cancelControllerIcon
        v2.buttons = v3
        v2.termsOfUseActivated = props.showTermsOfUse
            and function() -- Line: 406; upvalues: self (upval), props (upval)
                self:reportUserInput("TermsOfService")
                props.showTermsOfUse()
                props.flowComplete()
            end
            or nil
        v2.screenSize = props.screenSize

        return createElement_2(v1, v2)
    end

    return v1
end

function v1:constructU13ConfirmPromptAnimatorObj()
    -- Line: 532
    -- upvalues: RobuxUpsellFlowState (val), Roact (val), U13ConfirmPrompt (val)
    local props = self.props
    self:BindCancelAction()

    return {
        shouldAnimate = props.shouldAnimate,
        shouldShow = props.purchaseState == RobuxUpsellFlowState.PurchaseWarning,
        renderChildren = function() -- Line: 540; upvalues: Roact (upval), U13ConfirmPrompt (upval), props (val), self (val)
            return Roact.createElement(
                U13ConfirmPrompt,
                {
                    screenSize = props.screenSize,
                    modalType = props.u13ConfirmType,
                    doneControllerIcon = props.acceptControllerIcon,
                    cancelControllerIcon = props.cancelControllerIcon,
                    doneActivated = function() -- Line: 549; upvalues: self (upval), props (upval)
                        self:reportUserInput("Confirm")
                        props.acceptPurchaseWarning()
                        self:closeCentralOverlay()
                    end,
                    cancelActivated = function() -- Line: 554; upvalues: self (upval), props (upval)
                        self:reportUserInput("Cancel")
                        props.cancelPurchase()
                        self:closeCentralOverlay()
                    end,
                }
            )
        end,
    }
end

function v1:constructPurchaseErrorPromptAnimatorObj()
    -- Line: 564
    -- upvalues: RobuxUpsellFlowState (val), PurchaseErrorType (val), FFlagAddCenterDialogForUnifiedPurchaseModal (val)
    -- upvalues: Roact (val), UnifiedRobuxUpsellModalTooExpensiveV2 (val), UnifiedRobuxUpsellModalTooExpensive (val)
    -- upvalues: FFlagUnifiedPurchaseFlowMarketplaceUIImprovements (val), shouldShowNewUpsellModalExperiment (val)
    -- upvalues: DesktopUpsellExperiment (val), RobuxUpsellModalTooExpensiveFallback (val), PurchaseErrorPrompt (val)
    local props = self.props
    self:BindCancelAction()

    return {
        shouldAnimate = props.shouldAnimate,
        shouldShow = props.purchaseState == RobuxUpsellFlowState.Error,
        renderChildren = function()
            -- Line: 572
            -- upvalues: props (val), PurchaseErrorType (upval), FFlagAddCenterDialogForUnifiedPurchaseModal (upval)
            -- upvalues: Roact (upval), UnifiedRobuxUpsellModalTooExpensiveV2 (upval), self (val)
            -- upvalues: UnifiedRobuxUpsellModalTooExpensive (upval)
            -- upvalues: FFlagUnifiedPurchaseFlowMarketplaceUIImprovements (upval)
            -- upvalues: shouldShowNewUpsellModalExperiment (upval), DesktopUpsellExperiment (upval)
            -- upvalues: RobuxUpsellModalTooExpensiveFallback (upval), PurchaseErrorPrompt (upval)
            if props.errorType == PurchaseErrorType.NotEnoughRobuxInApp then
                if FFlagAddCenterDialogForUnifiedPurchaseModal then
                    return (Roact.createElement(
                        UnifiedRobuxUpsellModalTooExpensiveV2,
                        {
                            product = {
                                model = props.model,
                                itemIcon = props.itemIcon,
                                itemName = props.itemName,
                                itemRobuxCost = props.itemRobuxCost,
                            },
                            balanceAmount = props.beforeRobuxBalance,
                            buttons = {
                                buyItemActivated = function() -- Line: 586; upvalues: self (upval), props (upval)
                                    self:reportUserInput("Buy Robux")
                                    props.openBuyRobux()
                                    props.flowComplete()
                                    self:closeCentralOverlay()
                                end,
                                cancelPurchaseActivated = function() -- Line: 592; upvalues: self (upval), props (upval)
                                    self:reportUserInput("Cancel")
                                    props.flowComplete()
                                    self:closeCentralOverlay()
                                end,
                            },
                            purchaseModalType = props.unifiedProductPurchaseModalType,
                            screenSize = props.screenSize,
                        }
                    ))
                end

                return (Roact.createElement(
                    UnifiedRobuxUpsellModalTooExpensive,
                    {
                        product = {
                            model = props.model,
                            itemIcon = props.itemIcon,
                            itemName = props.itemName,
                            itemRobuxCost = props.itemRobuxCost,
                        },
                        balanceAmount = props.beforeRobuxBalance,
                        hideUserRobuxBalance = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
                            nil
                        else
                            props.hideUserRobuxBalance,
                        buttons = {
                            buyItemActivated = function() -- Line: 617; upvalues: self (upval), props (upval)
                                self:reportUserInput("Buy Robux")
                                props.openBuyRobux()
                                props.flowComplete()
                                self:closeCentralOverlay()
                            end,
                            cancelPurchaseActivated = function() -- Line: 624; upvalues: self (upval), props (upval)
                                self:reportUserInput("Cancel")
                                props.flowComplete()
                                self:closeCentralOverlay()
                            end,
                        },
                        isQuest = props.isQuest,
                        screenSize = props.screenSize,
                        purchaseModalType = props.unifiedProductPurchaseModalType,
                    }
                ))
            end

            if props.errorType ~= PurchaseErrorType.NotEnoughRobux then
                return Roact.createElement(
                    PurchaseErrorPrompt,
                    {
                        screenSize = props.screenSize,
                        errorType = props.errorType,
                        economicRestrictionError = props.economicRestrictionError,
                        doneControllerIcon = props.acceptControllerIcon,
                        doneActivated = function() -- Line: 667; upvalues: self (upval), props (upval)
                            self:reportUserInput("Done")
                            props.flowComplete()
                            self:closeCentralOverlay()
                        end,
                    }
                )
            end

            if not shouldShowNewUpsellModalExperiment()
                and not DesktopUpsellExperiment.shouldShowNewModal() then
                return Roact.createElement(
                    PurchaseErrorPrompt,
                    {
                        screenSize = props.screenSize,
                        errorType = props.errorType,
                        economicRestrictionError = props.economicRestrictionError,
                        doneControllerIcon = props.acceptControllerIcon,
                        doneActivated = function() -- Line: 667; upvalues: self (upval), props (upval)
                            self:reportUserInput("Done")
                            props.flowComplete()
                            self:closeCentralOverlay()
                        end,
                    }
                )
            end

            return Roact.createElement(
                RobuxUpsellModalTooExpensiveFallback,
                {
                    product = {
                        model = props.model,
                        itemIcon = props.itemIcon,
                        itemName = props.itemName,
                        itemRobuxCost = props.itemRobuxCost,
                    },
                    balanceAmount = props.beforeRobuxBalance,
                    doneActivated = function() -- Line: 649; upvalues: self (upval), props (upval)
                        self:reportUserInput("Done")
                        props.flowComplete()
                        self:closeCentralOverlay()
                    end,
                    doneControllerIcon = props.acceptControllerIcon,
                    isQuest = props.isQuest,
                    screenSize = props.screenSize,
                }
            )
        end,
    }
end

function v1:constructTwoStepRequiredAnimatorObj()
    -- Line: 677
    -- upvalues: RobuxUpsellFlowState (val), Roact (val), TwoStepReqPrompt (val)
    local props = self.props
    self:BindCancelAction()

    return {
        shouldAnimate = props.shouldAnimate,
        shouldShow = props.purchaseState == RobuxUpsellFlowState.TwoStepRequired,
        renderChildren = function() -- Line: 685; upvalues: Roact (upval), TwoStepReqPrompt (upval), props (val), self (val)
            return Roact.createElement(
                TwoStepReqPrompt,
                {
                    screenSize = props.screenSize,
                    doneControllerIcon = props.acceptControllerIcon,
                    openSecuritySettings = function() -- Line: 691; upvalues: self (upval), props (upval)
                        self:reportUserInput("GoToSecuritySettings")
                        props.openSecuritySettings()
                        props.flowComplete()
                        self:closeCentralOverlay()
                    end,
                    closePrompt = function() -- Line: 697; upvalues: self (upval), props (upval)
                        self:reportUserInput("Cancel")
                        props.flowComplete()
                        self:closeCentralOverlay()
                    end,
                }
            )
        end,
    }
end

function v1:constructRobuxUpsellSuccessPromptAnimatorObj()
    -- Line: 707
    -- upvalues: RobuxUpsellFlowState (val), u244 (val), getAppContext (val), Roact (val)
    -- upvalues: UnifiedPurchaseCompletionModalV2 (val), UnifiedPurchaseModalTypeEnum (val)
    -- upvalues: UnifiedPurchaseCompletionModal (val), RobuxUpsellSuccessPrompt (val)
    local props = self.props
    self:BindCancelAction()

    return {
        shouldAnimate = props.shouldAnimate,
        shouldShow = props.purchaseState == RobuxUpsellFlowState.Success,
        renderChildren = function()
            -- Line: 715
            -- upvalues: props (val), u244 (upval), getAppContext (upval), Roact (upval)
            -- upvalues: UnifiedPurchaseCompletionModalV2 (upval), self (val), UnifiedPurchaseModalTypeEnum (upval)
            -- upvalues: UnifiedPurchaseCompletionModal (upval), RobuxUpsellSuccessPrompt (upval)
            local v1 = props.beforeRobuxBalance - props.itemRobuxCost
            local v2 = if not (v1 < 0) then v1 else v1 + props.iapRobuxAmount

            if props.useUnifiedProductPurchaseModal then
                if u244 and getAppContext() == "UA" then
                    return Roact.createElement(
                        UnifiedPurchaseCompletionModalV2,
                        {
                            buttons = {
                                onActivated = function() -- Line: 726; upvalues: self (upval), props (upval)
                                    self:reportUserInput("Done")
                                    props.flowComplete()
                                    self:closeCentralOverlay()
                                end,
                            },
                            isMultiItem = props.unifiedProductPurchaseModalType
                                == UnifiedPurchaseModalTypeEnum.MultiItem,
                            itemName = props.itemName,
                        }
                    )
                end

                return Roact.createElement(
                    UnifiedPurchaseCompletionModal,
                    {
                        buttons = {
                            onActivated = function() -- Line: 738; upvalues: self (upval), props (upval)
                                self:reportUserInput("Done")
                                props.flowComplete()
                                self:closeCentralOverlay()
                            end,
                        },
                        isMultiItem = props.unifiedProductPurchaseModalType == UnifiedPurchaseModalTypeEnum.MultiItem,
                        itemName = props.itemName,
                    }
                )
            end

            local createElement_3 = Roact.createElement
            local v3 = RobuxUpsellSuccessPrompt
            local v4 = {
                screenSize = props.screenSize,
                model = props.model,
                itemIcon = props.itemIcon,
                itemName = props.itemName,
                balance = v2,
                confirmControllerIcon = props.acceptControllerIcon,
                cancelControllerIcon = props.cancelControllerIcon,
                doneActivated = function() -- Line: 757; upvalues: self (upval), props (upval)
                    self:reportUserInput("Done")
                    props.flowComplete()
                    self:closeCentralOverlay()
                end,
            }
            v4.equipActivated = props.equipItem
                and function() -- Line: 762; upvalues: self (upval), props (upval)
                    self:reportUserInput("Equip")
                    props.equipItem()
                    self:closeCentralOverlay()
                end
                or nil

            return createElement_3(v3, v4)
        end,
    }
end

function v1:constructInsufficientRobuxAnimatorObj()
    -- Line: 772
    -- upvalues: RobuxUpsellFlowState (val), shouldShowNewUpsellModalExperiment (val), DesktopUpsellExperiment (val)
    -- upvalues: Roact (val), RobuxUpsellModalTooExpensive (val), InsufficientRobuxPrompt (val)
    local props = self.props
    self:BindCancelAction()

    return {
        shouldAnimate = props.shouldAnimate,
        shouldShow = props.purchaseState == RobuxUpsellFlowState.GenericPurchaseModal,
        renderChildren = function()
            -- Line: 780
            -- upvalues: shouldShowNewUpsellModalExperiment (upval), DesktopUpsellExperiment (upval), Roact (upval)
            -- upvalues: RobuxUpsellModalTooExpensive (upval), props (val), self (val), InsufficientRobuxPrompt (upval)
            if not shouldShowNewUpsellModalExperiment()
                and not DesktopUpsellExperiment.shouldShowNewModal() then
                return Roact.createElement(
                    InsufficientRobuxPrompt,
                    {
                        screenSize = props.screenSize,
                        robuxBalance = props.beforeRobuxBalance,
                        buyRobux = function() -- Line: 816; upvalues: self (upval), props (upval)
                            self:reportUserInput("Buy Robux")
                            props.openBuyRobux()
                            props.flowComplete()
                            self:closeCentralOverlay()
                        end,
                        closePrompt = function() -- Line: 822; upvalues: self (upval), props (upval)
                            self:reportUserInput("Cancel")
                            props.flowComplete()
                            self:closeCentralOverlay()
                        end,
                    }
                )
            end

            return Roact.createElement(
                RobuxUpsellModalTooExpensive,
                {
                    product = {
                        model = props.model,
                        itemIcon = props.itemIcon,
                        itemName = props.itemName,
                        itemRobuxCost = props.itemRobuxCost,
                    },
                    balanceAmount = props.beforeRobuxBalance,
                    buttons = {
                        buyItemActivated = function() -- Line: 792; upvalues: self (upval), props (upval)
                            self:reportUserInput("Buy Robux")
                            props.openBuyRobux()
                            props.flowComplete()
                            self:closeCentralOverlay()
                        end,
                        buyItemControllerIcon = props.acceptControllerIcon,
                        cancelPurchaseActivated = function() -- Line: 800; upvalues: self (upval), props (upval)
                            self:reportUserInput("Cancel")
                            props.flowComplete()
                            self:closeCentralOverlay()
                        end,
                        cancelControllerIcon = props.cancelControllerIcon,
                    },
                    isQuest = props.isQuest,
                    screenSize = props.screenSize,
                }
            )
        end,
    }
end

function v1:constructInsufficientRobuxProductAnimatorObj()
    -- Line: 832
    -- upvalues: RobuxUpsellFlowState (val), Roact (val), InsufficientRobuxProductPrompt (val)
    local props = self.props
    self:BindCancelAction()

    return {
        shouldAnimate = props.shouldAnimate,
        shouldShow = props.purchaseState == RobuxUpsellFlowState.LargeRobuxPurchaseModal,
        renderChildren = function()
            -- Line: 840
            -- upvalues: Roact (upval), InsufficientRobuxProductPrompt (upval), props (val), self (val)
            return Roact.createElement(
                InsufficientRobuxProductPrompt,
                {
                    screenSize = props.screenSize,
                    model = props.model,
                    itemIcon = props.itemIcon,
                    itemName = props.itemName,
                    itemRobuxCost = props.itemRobuxCost,
                    balanceAmount = props.beforeRobuxBalance,
                    acceptControllerIcon = props.acceptControllerIcon,
                    cancelControllerIcon = props.cancelControllerIcon,
                    robuxStoreActivated = function() -- Line: 853; upvalues: self (upval), props (upval)
                        self:reportUserInput("Go to Robux store")
                        props.openBuyRobux()
                        self:closeCentralOverlay()
                    end,
                    cancelPurchaseActivated = function() -- Line: 858; upvalues: self (upval), props (upval)
                        self:reportUserInput("Cancel")
                        props.flowComplete()
                        self:closeCentralOverlay()
                    end,
                }
            )
        end,
    }
end

function v1:constructLeaveRobloxPromptAnimatorObj()
    -- Line: 868
    -- upvalues: RobuxUpsellFlowState (val), Roact (val), LeaveRobloxPrompt (val)
    local props = self.props
    self:BindCancelAction()

    return {
        shouldAnimate = props.shouldAnimate,
        shouldShow = props.purchaseState == RobuxUpsellFlowState.LeaveRobloxWarning,
        renderChildren = function() -- Line: 876; upvalues: Roact (upval), LeaveRobloxPrompt (upval), props (val), self (val)
            return Roact.createElement(
                LeaveRobloxPrompt,
                {
                    screenSize = props.screenSize,
                    cancelActivated = function() -- Line: 880; upvalues: self (upval)
                        self:closeCentralOverlay()
                    end,
                    continueActivated = function() -- Line: 883; upvalues: props (upval)
                        props.openVngShop()
                    end,
                }
            )
        end,
    }
end

function v1:constructPurchaseVPCPromptAnimatorObj()
    -- Line: 891
    -- upvalues: RobuxUpsellFlowState (val), Roact (val), VerifiedParentalConsentDialog (val)
    local props = self.props
    self:BindCancelAction()

    return {
        shouldAnimate = props.shouldAnimate,
        shouldShow = props.purchaseState == RobuxUpsellFlowState.PurchaseVPCModal,
        renderChildren = function()
            -- Line: 899
            -- upvalues: Roact (upval), VerifiedParentalConsentDialog (upval), props (val), self (val)
            local createElement = Roact.createElement
            local v1 = VerifiedParentalConsentDialog
            local v2 = {
                screenSize = props.screenSize,
                isActionable = props.openSettingsPage ~= nil,
                modalType = props.purchaseVPCType,
            }
            local openSettingsPage = props.openSettingsPage
                and function() -- Line: 904; upvalues: self (upval), props (upval)
                    self:reportUserInput("Confirm")
                    props.openSettingsPage()
                    props.flowComplete()
                end
            v2.onAction = openSettingsPage

            function v2.onDismiss() -- Line: 909; upvalues: self (upval), props (upval)
                self:reportUserInput("Cancel")
                props.cancelPurchase()
                self:closeCentralOverlay()
            end

            return createElement(v1, v2)
        end,
    }
end

function v1:dispatchCentralOverlayAndRenderModal(a2)
    -- Line: 921
    -- upvalues: getEnableCentralOverlayForUpsellPrompt (val), RobuxUpsellFlowState (val), Constants (val)
    -- types: self: table, a2: table
    if getEnableCentralOverlayForUpsellPrompt() and a2.dispatchCentralOverlay then
        local purchaseState = a2.purchaseState

        if purchaseState == RobuxUpsellFlowState.PurchaseModal then
            a2.dispatchCentralOverlay(Constants.CENTRAL_OVERLAY_TYPE_ANIMATOR, self:constructRobuxUpsellPromptAnimatorObj())
            return
        end

        if purchaseState == RobuxUpsellFlowState.PurchaseWarning then
            a2.dispatchCentralOverlay(Constants.CENTRAL_OVERLAY_TYPE_ANIMATOR, self:constructU13ConfirmPromptAnimatorObj())
        end

        if purchaseState == RobuxUpsellFlowState.Error then
            a2.dispatchCentralOverlay(Constants.CENTRAL_OVERLAY_TYPE_ANIMATOR, self:constructPurchaseErrorPromptAnimatorObj())
        end

        if purchaseState == RobuxUpsellFlowState.TwoStepRequired then
            a2.dispatchCentralOverlay(Constants.CENTRAL_OVERLAY_TYPE_ANIMATOR, self:constructTwoStepRequiredAnimatorObj())
        end

        if purchaseState == RobuxUpsellFlowState.Success then
            a2.dispatchCentralOverlay(Constants.CENTRAL_OVERLAY_TYPE_ANIMATOR, self:constructRobuxUpsellSuccessPromptAnimatorObj())
        end

        if purchaseState == RobuxUpsellFlowState.GenericPurchaseModal then
            a2.dispatchCentralOverlay(Constants.CENTRAL_OVERLAY_TYPE_ANIMATOR, self:constructInsufficientRobuxAnimatorObj())
        end

        if purchaseState == RobuxUpsellFlowState.LargeRobuxPurchaseModal then
            a2.dispatchCentralOverlay(Constants.CENTRAL_OVERLAY_TYPE_ANIMATOR, self:constructInsufficientRobuxProductAnimatorObj())
        end

        if purchaseState == RobuxUpsellFlowState.LeaveRobloxWarning then
            a2.dispatchCentralOverlay(Constants.CENTRAL_OVERLAY_TYPE_ANIMATOR, self:constructLeaveRobloxPromptAnimatorObj())
        end

        if purchaseState == RobuxUpsellFlowState.PurchaseVPCModal then
            a2.dispatchCentralOverlay(Constants.CENTRAL_OVERLAY_TYPE_ANIMATOR, self:constructPurchaseVPCPromptAnimatorObj())
        end
    end
end

function v1:reportModalShown()
    -- Line: 1002
    -- upvalues: getModalShownEventData (val), RobuxUpsellFlowState (val), HttpService (val)
    local props = self.props
    local state = self.state

    if not self.props.onAnalyticEvent then
        return
    end

    props.onAnalyticEvent(
        "UserPurchaseFlow",
        (getModalShownEventData(
            state.analyticId,
            props.eventPrefix,
            "RobuxUpsell",
            RobuxUpsellFlowState.toRawValue(props.purchaseState),
            HttpService:JSONEncode({
                universe_id = tostring(game.GameId),
                item_product_id = tostring(props.itemProductId),
                item_name = props.itemName,
                price = tostring(props.itemRobuxCost),
                user_balance = tostring(props.beforeRobuxBalance) or nil,
                package_robux_amount = tostring(props.iapRobuxAmount) or nil,
                package_cost = props.iapCostStr or nil,
            })
        ))
    )
end

function v1:reportUserInput(a2)
    -- Line: 1031
    -- upvalues: getUserInputEventData (val), RobuxUpsellFlowState (val), HttpService (val), Players (val)
    -- upvalues: default (val), InGameRobuxUpsellEvent (val)
    -- types: self: table, a2: string
    local props = self.props
    local v1 = getUserInputEventData(
        self.state.analyticId,
        props.eventPrefix,
        "RobuxUpsell",
        RobuxUpsellFlowState.toRawValue(props.purchaseState),
        a2,
        HttpService:JSONEncode({
            universe_id = tostring(game.GameId),
            item_product_id = tostring(props.itemProductId),
            item_name = props.itemName,
            price = tostring(props.itemRobuxCost),
            user_balance = tostring(props.beforeRobuxBalance) or nil,
            package_robux_amount = tostring(props.iapRobuxAmount) or nil,
            package_cost = props.iapCostStr or nil,
        })
    )

    if not game:GetFastFlag("DisableNonSchematizedInGameRobuxUpsellEvent")
        and self.props.onAnalyticEvent then
        props.onAnalyticEvent("UserPurchaseFlow", v1)
    end

    local UserId = nil

    if Players.LocalPlayer and 0 < Players.LocalPlayer.UserId then
        UserId = Players.LocalPlayer.UserId
    end

    default:logRobloxTelemetryEvent(
        InGameRobuxUpsellEvent,
        {Enum.TelemetryStandardizedField.AddOsInfo},
        {
            universe_id = game.GameId,
            price = props.itemRobuxCost,
            view_name = v1.view_name,
            purchase_event_type = v1.purchase_event_type,
            input_type = a2,
            user_id = tostring(UserId),
        }
    )
end

function v1.purchaseStateToOverlayState(a1, a2)
    -- Line: 1071
    -- upvalues: RobuxUpsellFlowState (val), LoadingOverlayState (val)
    if a2 == RobuxUpsellFlowState.Loading then
        return LoadingOverlayState.Loading
    end

    if a2 == RobuxUpsellFlowState.RobuxPurchasePending then
        return LoadingOverlayState.PurchasingRobux
    end

    if a2 == RobuxUpsellFlowState.RobuxGrantPending then
        return LoadingOverlayState.WaitingForRobux
    end

    if a2 == RobuxUpsellFlowState.ItemPurchasePending then
        return LoadingOverlayState.PurchasingItem
    end

    if a2 == RobuxUpsellFlowState.None then
        return nil
    end

    return LoadingOverlayState.None
end

function v1:getChildrenElements() -- Line: 1088; upvalues: Roact (val), Animator (val)
    return {
        RobuxUpsellPromptAnimator = Roact.createElement(Animator, self:constructRobuxUpsellPromptAnimatorObj()),
        U13ConfirmPromptAnimator = Roact.createElement(Animator, self:constructU13ConfirmPromptAnimatorObj()),
        PurchaseErrorPromptAnimator = Roact.createElement(Animator, self:constructPurchaseErrorPromptAnimatorObj()),
        TwoStepRequiredAnimator = Roact.createElement(Animator, self:constructTwoStepRequiredAnimatorObj()),
        RobuxUpsellSuccessPromptAnimator = Roact.createElement(Animator, self:constructRobuxUpsellSuccessPromptAnimatorObj()),
        InsufficientRobuxAnimator = Roact.createElement(Animator, self:constructInsufficientRobuxAnimatorObj()),
        InsufficientRobuxProductAnimator = Roact.createElement(Animator, self:constructInsufficientRobuxProductAnimatorObj()),
        PurchaseVPCPromptAnimator = Roact.createElement(Animator, self:constructPurchaseVPCPromptAnimatorObj()),
    }
end

function v1.render(a1)
    -- Line: 1107
    -- upvalues: getEnableCentralOverlayForUpsellPrompt (val), Roact (val), LoadingOverlay (val)
    local props = a1.props
    local v1 = {}

    if not getEnableCentralOverlayForUpsellPrompt() or not props.dispatchCentralOverlay then
        v1 = a1:getChildrenElements()
    end

    return Roact.createElement(
        LoadingOverlay,
        {
            shouldAnimate = props.shouldAnimate,
            loadingState = a1:purchaseStateToOverlayState(props.purchaseState),
        },
        v1
    )
end

return v1