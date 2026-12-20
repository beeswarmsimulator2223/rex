-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.RobuxUpsell.RobuxUpsellOverlay
-- Decompile time: 39.93 ms

local Players = game:GetService("Players")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local PurchasePromptDeps = require(Parent.PurchasePromptDeps)
local Roact = PurchasePromptDeps.Roact
local IAPExperience = PurchasePromptDeps.IAPExperience
local RobuxUpsellFlow = IAPExperience.PurchaseFlow.RobuxUpsellFlow
local RobuxUpsellFlowState = IAPExperience.PurchaseFlow.RobuxUpsellFlowState
local U13ConfirmType = IAPExperience.PurchaseFlow.U13ConfirmType
local ManageRecommendationsInputOwner = IAPExperience.ManageRecommendationsInputOwner
local FFlagPurchasePromptVLOPUpsellSettingsEntryPoint = IAPExperience.Flags.FFlagPurchasePromptVLOPUpsellSettingsEntryPoint
local FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint = IAPExperience.Flags.FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint
local PurchaseErrorType = IAPExperience.PurchaseFlow.PurchaseErrorType

require(PurchasePrompt.Models.RobuxUpsell)

local PromptState = require(PurchasePrompt.Enums.PromptState)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local VPCModalType = require(PurchasePrompt.Enums.VPCModalType)
local AppContext = require(PurchasePrompt.Utils.AppContext)
local v1 = Roact.PureComponent:extend(script.Name)
local GetFFlagDisablePurchasePromptFunctionForMaquettes = require(PurchasePrompt.Flags.GetFFlagDisablePurchasePromptFunctionForMaquettes)
local PaymentPlatform = require(PurchasePrompt.Enums.PaymentPlatform)
local getPaymentPlatform = require(PurchasePrompt.Utils.getPaymentPlatform)
local getUnifiedPurchaseModalType = require(PurchasePrompt.Utils.getUnifiedPurchaseModalType)
local isAvatarItemPurchase = require(PurchasePrompt.Utils.isAvatarItemPurchase)
local emitPerformanceMetrics = require(PurchasePrompt.Utils.emitPerformanceMetrics)
local ExternalSettings = require(PurchasePrompt.Services.ExternalSettings)
local UnifiedPurchaseTelemetry = require(PurchasePrompt.Events.UnifiedPurchaseTelemetry)
local logUnifiedPurchaseTelemetryCounter = require(PurchasePrompt.Utils.logUnifiedPurchaseTelemetryCounter)
local sendUnifiedPurchaseEventLog = require(PurchasePrompt.Utils.sendUnifiedPurchaseEventLog)
local deriveUnifiedPurchaseEventRobuxPrice = require(PurchasePrompt.Utils.deriveUnifiedPurchaseEventRobuxPrice)
local UnifiedPurchaseEventNameEnum = require(PurchasePrompt.Enums.UnifiedPurchaseEventNameEnum)
local Constants = require(PurchasePrompt.Misc.Constants)
local HttpService = game:GetService("HttpService")
local FFlagFixCountersForUpsellModalShown = require(PurchasePrompt.Flags.FFlagFixCountersForUpsellModalShown)
local FFlagUnifiedPurchaseFlowMarketplaceUIImprovements = require(Parent.SharedFlags).FFlagUnifiedPurchaseFlowMarketplaceUIImprovements
local FFlagAddPerformanceMetricsToUnifiedPurchaseModal = require(Parent.SharedFlags).FFlagAddPerformanceMetricsToUnifiedPurchaseModal
local FFlagSkipBuyDelayForExperienceShop = require(PurchasePrompt.Flags.FFlagSkipBuyDelayForExperienceShop)
local FFlagLuaAppsEnablePromptVIPServerPurchase = require(Parent.SharedFlags).FFlagLuaAppsEnablePromptVIPServerPurchase

require(Parent.IAPExperience)

function v1.init(a1)
    -- Line: 129
    -- upvalues: FFlagSkipBuyDelayForExperienceShop (val), logUnifiedPurchaseTelemetryCounter (val)
    -- upvalues: UnifiedPurchaseTelemetry (val), UnifiedPurchaseEventNameEnum (val), Players (val), PromptState (val)
    -- upvalues: PurchaseError (val), FFlagFixCountersForUpsellModalShown (val)
    -- upvalues: FFlagAddPerformanceMetricsToUnifiedPurchaseModal (val), emitPerformanceMetrics (val), Constants (val)
    function a1.shouldUseDelayedInput() -- Line: 132; upvalues: FFlagSkipBuyDelayForExperienceShop (upval), a1 (val)
        if FFlagSkipBuyDelayForExperienceShop and a1.props.isFromInExperienceShop then
            return false
        end

        return true
    end

    a1.state = {canAcceptInput = not a1.shouldUseDelayedInput()}

    function a1.dispatchFetchPurchaseWarning()
        -- Line: 143
        -- upvalues: a1 (val), logUnifiedPurchaseTelemetryCounter (upval), UnifiedPurchaseTelemetry (upval)
        -- upvalues: UnifiedPurchaseEventNameEnum (upval)
        local props = a1.props

        if a1.props.useUnifiedProductPurchaseModal then
            local purchaseAnalyticsMetadata = a1.props.purchaseAnalyticsMetadata or {}
            logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedRobuxUpsellModalBuyButtonClickedCounter, purchaseAnalyticsMetadata.surface, purchaseAnalyticsMetadata.productType)
            a1:emitUnifiedPurchaseTelemetry(UnifiedPurchaseEventNameEnum.RobuxUpsellModalBuyClicked)
        end

        return a1.props.dispatchFetchPurchaseWarning(props.robuxProviderId)
    end

    function a1.promptRobuxPurchase() -- Line: 158; upvalues: a1 (val)
        local props = a1.props
        a1.props.promptRobuxPurchase(a1.props.networking, props.robuxProviderId, props.robuxProductId)
    end

    function a1.onDelayedInputComplete() -- Line: 163; upvalues: a1 (val)
        a1:setState({canAcceptInput = true})
    end

    function a1.canAcceptInput() -- Line: 169; upvalues: a1 (val), Players (upval)
        local state = a1.state

        if Players and Players.LocalPlayer and Players.LocalPlayer.GameplayPaused then
            return false
        end

        return state.canAcceptInput
    end

    function a1.confirmButtonPressed() -- Line: 179; upvalues: a1 (val), PromptState (upval), PurchaseError (upval)
        local props = a1.props
        local promptState = props.promptState
        local purchaseError = props.purchaseError

        if not a1.canAcceptInput() then
            return
        end

        if promptState == PromptState.RobuxUpsell then
            props.dispatchFetchPurchaseWarning()
            return
        end

        if promptState == PromptState.LargeRobuxUpsell then
            props.openRobuxStore()
            return
        end

        if promptState ~= PromptState.U13PaymentModal
            and promptState ~= PromptState.U13MonthlyThreshold1Modal
            and promptState ~= PromptState.U13MonthlyThreshold2Modal
            and promptState ~= PromptState.ParentalConsentWarningPaymentModal13To17 then
            if promptState == PromptState.PurchaseComplete then
                props.endPurchase()
                return
            end

            if promptState ~= PromptState.Error then
                return
            end

            if purchaseError ~= PurchaseError.TwoFactorNeeded
                and purchaseError ~= PurchaseError.TwoFactorNeededSettings then
                props.endPurchase()
                return
            end

            props.openSecuritySettings()

            return
        end

        props.promptRobuxPurchase()
    end

    function a1.cancelButtonPressed() -- Line: 219; upvalues: a1 (val)
        a1.props.endPurchase()
    end

    function a1.onBuyItemButtonMounted(a1_2)
        -- Line: 225
        -- upvalues: a1 (val), FFlagFixCountersForUpsellModalShown (upval), logUnifiedPurchaseTelemetryCounter (upval)
        -- upvalues: UnifiedPurchaseTelemetry (upval), UnifiedPurchaseEventNameEnum (upval)
        -- upvalues: FFlagAddPerformanceMetricsToUnifiedPurchaseModal (upval), emitPerformanceMetrics (upval)
        -- upvalues: Constants (upval)
        -- types: a1_2: userdata?
        local purchaseAnalyticsMetadata = a1.props.purchaseAnalyticsMetadata or {}

        if not FFlagFixCountersForUpsellModalShown then
            logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedRobuxUpsellModalBuyButtonClickedCounter, purchaseAnalyticsMetadata.surface, purchaseAnalyticsMetadata.productType)
        else
            logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedRobuxUpsellModalShownCounter, purchaseAnalyticsMetadata.surface, purchaseAnalyticsMetadata.productType)
        end

        a1:emitUnifiedPurchaseTelemetry(UnifiedPurchaseEventNameEnum.RobuxUpsellModalShown)

        if FFlagAddPerformanceMetricsToUnifiedPurchaseModal
            and purchaseAnalyticsMetadata
            and purchaseAnalyticsMetadata.surface then
            emitPerformanceMetrics(Constants.PerformanceMetrics.IntervalName.RobuxUpsellModalShown, purchaseAnalyticsMetadata.surface)
        end
    end
end

function v1.didMount(a1)
    -- Line: 254
    -- upvalues: ContextActionService (val), FFlagPurchasePromptVLOPUpsellSettingsEntryPoint (val)
    -- upvalues: FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint (val), ManageRecommendationsInputOwner (val)
    -- upvalues: GuiService (val)
    local ButtonA = Enum.KeyCode.ButtonA
    ContextActionService:BindCoreAction(
        "ProductPurchaseConfirmButtonBind",
        function(a1_2, a2, a3)
            -- Line: 255
            -- upvalues: FFlagPurchasePromptVLOPUpsellSettingsEntryPoint (upval)
            -- upvalues: FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint (upval)
            -- upvalues: ManageRecommendationsInputOwner (upval), GuiService (upval), a1 (val)
            if not FFlagPurchasePromptVLOPUpsellSettingsEntryPoint
                and not FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then
                if a2 == Enum.UserInputState.Begin then
                    a1.confirmButtonPressed()
                end

                return Enum.ContextActionResult.Sink
            end

            if ManageRecommendationsInputOwner.ownsInput(GuiService.SelectedCoreObject) then
                return Enum.ContextActionResult.Pass
            end

            if a2 == Enum.UserInputState.Begin then
                a1.confirmButtonPressed()
            end

            return Enum.ContextActionResult.Sink
        end,
        false,
        ButtonA
    )

    local ButtonB = Enum.KeyCode.ButtonB
    ContextActionService:BindCoreAction(
        "ProductPurchaseCancelButtonBind",
        function(a1_2, a2, a3)
            -- Line: 268
            -- upvalues: FFlagPurchasePromptVLOPUpsellSettingsEntryPoint (upval)
            -- upvalues: FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint (upval)
            -- upvalues: ManageRecommendationsInputOwner (upval), a1 (val)
            if not FFlagPurchasePromptVLOPUpsellSettingsEntryPoint
                and not FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then
                if a2 == Enum.UserInputState.Begin then
                    a1.cancelButtonPressed()
                end

                return Enum.ContextActionResult.Sink
            end

            if ManageRecommendationsInputOwner.isOpen() then
                return Enum.ContextActionResult.Pass
            end

            if a2 == Enum.UserInputState.Begin then
                a1.cancelButtonPressed()
            end

            return Enum.ContextActionResult.Sink
        end,
        false,
        ButtonB
    )
end

function v1.willUnmount(a1) -- Line: 283; upvalues: ContextActionService (val)
    ContextActionService:UnbindCoreAction("ProductPurchaseConfirmButtonBind")
    ContextActionService:UnbindCoreAction("ProductPurchaseCancelButtonBind")
end

function v1:getFlowState() -- Line: 288; upvalues: PromptState (val), RobuxUpsellFlowState (val), PurchaseError (val)
    local props = self.props
    local promptState = props.promptState
    local purchaseError = props.purchaseError

    if promptState == PromptState.RobuxUpsell then
        return RobuxUpsellFlowState.PurchaseModal
    end

    if promptState == PromptState.LargeRobuxUpsell then
        return RobuxUpsellFlowState.LargeRobuxPurchaseModal
    end

    if promptState == PromptState.PurchaseInProgress then
        return RobuxUpsellFlowState.ItemPurchasePending
    end

    if promptState == PromptState.UpsellInProgress then
        return RobuxUpsellFlowState.RobuxPurchasePending
    end

    if promptState == PromptState.PollingBalance then
        return RobuxUpsellFlowState.RobuxGrantPending
    end

    if promptState == PromptState.U13PaymentModal
        or promptState == PromptState.U13MonthlyThreshold1Modal
        or promptState == PromptState.U13MonthlyThreshold2Modal then
        return RobuxUpsellFlowState.PurchaseWarning
    end

    if promptState == PromptState.PurchaseComplete then
        return RobuxUpsellFlowState.Success
    end

    if promptState == PromptState.LeaveRobloxWarning then
        return RobuxUpsellFlowState.LeaveRobloxWarning
    end

    if promptState == PromptState.EnablePurchaseVPCModal then
        return RobuxUpsellFlowState.PurchaseVPCModal
    end

    if promptState ~= PromptState.Error then
        return RobuxUpsellFlowState.None
    end

    if purchaseError ~= PurchaseError.TwoFactorNeeded
        and purchaseError ~= PurchaseError.TwoFactorNeededSettings then
        return RobuxUpsellFlowState.Error
    end

    return RobuxUpsellFlowState.TwoStepRequired
end

function v1:getU13ConfirmType() -- Line: 326; upvalues: PromptState (val), U13ConfirmType (val)
    local promptState = self.props.promptState

    if promptState == PromptState.U13PaymentModal then
        return U13ConfirmType.U13PaymentModal
    end

    if promptState == PromptState.U13MonthlyThreshold1Modal then
        return U13ConfirmType.U13MonthlyThreshold1Modal
    end

    if promptState == PromptState.U13MonthlyThreshold2Modal then
        return U13ConfirmType.U13MonthlyThreshold2Modal
    end

    if promptState == PromptState.ParentalConsentWarningPaymentModal13To17 then
        return U13ConfirmType.ParentalConsentWarningPaymentModal13To17
    end

    return U13ConfirmType.None
end

function v1:getErrorType() -- Line: 344; upvalues: PurchaseError (val), PurchaseErrorType (val), AppContext (val)
    local props = self.props

    if props.purchaseError == PurchaseError.AlreadyOwn then
        return PurchaseErrorType.AlreadyOwn
    end

    if props.purchaseError ~= PurchaseError.NotEnoughRobux
        and props.purchaseError ~= PurchaseError.NotEnoughRobuxXbox
        and props.purchaseError ~= PurchaseError.NotEnoughRobuxNoUpsell then
        if props.purchaseError == PurchaseError.Limited then
            return PurchaseErrorType.Limited
        end

        if props.purchaseError == PurchaseError.NotForSale then
            return PurchaseErrorType.NotForSale
        end

        if props.purchaseError == PurchaseError.NotForSaleHere then
            return PurchaseErrorType.NotForSaleExperience
        end

        if props.purchaseError == PurchaseError.PremiumOnly then
            return PurchaseErrorType.PremiumOnly
        end

        if props.purchaseError == PurchaseError.ThirdPartyDisabled then
            return PurchaseErrorType.ThirdPartyDisabled
        end

        if props.purchaseError == PurchaseError.Under13 then
            return PurchaseErrorType.Under13
        end

        if props.purchaseError == PurchaseError.InvalidFunds then
            return PurchaseErrorType.FailedGrant
        end

        if props.purchaseError == PurchaseError.InvalidFundsUnknown then
            return PurchaseErrorType.FailedGrantUnknown
        end

        if props.purchaseError == PurchaseError.EconomicRestriction then
            return PurchaseErrorType.EconomicRestriction
        end

        return PurchaseErrorType.Unknown
    end

    if props.useUnifiedProductPurchaseModal and AppContext.get() == AppContext.Enum.IN_APP then
        return PurchaseErrorType.NotEnoughRobuxInApp
    end

    return PurchaseErrorType.NotEnoughRobux
end

function v1:getVPCModalType() -- Line: 381; upvalues: PromptState (val), VPCModalType (val)
    if self.props.promptState == PromptState.EnablePurchaseVPCModal then
        return VPCModalType.toRawValue(VPCModalType.EnablePurchase)
    end

    return VPCModalType.toRawValue(VPCModalType.None)
end

function v1:emitUnifiedPurchaseTelemetry(a2)
    -- Line: 393
    -- upvalues: deriveUnifiedPurchaseEventRobuxPrice (val), HttpService (val), sendUnifiedPurchaseEventLog (val)
    local props = self.props
    local purchaseAnalyticsMetadata = props.purchaseAnalyticsMetadata or {}

    sendUnifiedPurchaseEventLog({
        event_name = a2,
        purchase_flow_uuid = purchaseAnalyticsMetadata.purchaseFlowUUID,
        product_id = purchaseAnalyticsMetadata.productId,
        product_type = purchaseAnalyticsMetadata.productType,
        product_target_id = purchaseAnalyticsMetadata.productTargetId,
        robux_price = deriveUnifiedPurchaseEventRobuxPrice(props.cartPricingResponse, purchaseAnalyticsMetadata.price),
        surface = purchaseAnalyticsMetadata.surface,
        user_roblox_balance = purchaseAnalyticsMetadata.userRobuxBalance,
        salelocation_universeid = purchaseAnalyticsMetadata.saleLocationUniverseId,
        product_universeid = purchaseAnalyticsMetadata.productUniverseId,
        event_metadata = HttpService:JSONEncode({
            upsell_robux_package_id = props.robuxProductId,
            upsell_robux_package_amount = props.iapRobuxAmount,
        }),
    })
end

function v1.render(a1)
    -- Line: 419
    -- upvalues: ExternalSettings (val), Roact (val), RobuxUpsellFlow (val), getUnifiedPurchaseModalType (val)
    -- upvalues: FFlagUnifiedPurchaseFlowMarketplaceUIImprovements (val)
    -- upvalues: FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint (val), isAvatarItemPurchase (val)
    -- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (val)
    -- upvalues: GetFFlagDisablePurchasePromptFunctionForMaquettes (val), getPaymentPlatform (val)
    -- upvalues: PaymentPlatform (val)
    local props = a1.props
    local v1 = ExternalSettings.new()
    local createElement = Roact.createElement
    local v2 = {
        screenSize = props.screenSize,
        shouldAnimate = true,
        isDelayedInput = a1.shouldUseDelayedInput(),
        onDelayedInputComplete = a1.onDelayedInputComplete,
        model = props.humanoidModel,
        itemIcon = props.itemIcon,
        itemProductId = props.itemProductId,
        itemName = props.itemName,
        itemRobuxCost = props.itemRobuxCost,
        virtualItemPrice = props.virtualItemPrice,
        iapCostStr = props.iapCostStr,
        iapRobuxAmount = props.iapRobuxAmount,
        beforeRobuxBalance = props.beforeRobuxBalance,
        useUpsellSuggestions = props.useUpsellSuggestions,
        upsellSuggestions = props.upsellSuggestions,
        selectedUpsellIndex = props.selectedUpsellIndex,
        onUpsellSuggestionsSelected = props.onUpsellSuggestionsSelected,
        virtualItemBadgeType = props.virtualItemBadgeType,
        useUnifiedProductPurchaseModal = props.useUnifiedProductPurchaseModal,
        unifiedProductPurchaseModalType = getUnifiedPurchaseModalType(props.requestType),
        onBuyItemButtonMounted = a1.onBuyItemButtonMounted,
    }
    v2.hideUserRobuxBalance = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
        nil
    else
        props.purchaseAnalyticsMetadata and props.purchaseAnalyticsMetadata.surface == "Catalog"
    v2.isMarketplacePurchase = if not FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then
        nil
    else
        isAvatarItemPurchase(props.requestType)
    v2.cartPricingResponse = props.cartPricingResponse
    v2.collectibleItemId = props.collectibleItemId
    v2.isCartPricingLoading = props.isCartPricingLoading
    v2.onCartOfferAppliedChanged = props.onCartOfferAppliedChanged
    v2.postPurchaseActions = props.postPurchaseActions
    v2.setPostPurchaseActions = props.setPostPurchaseActions
    v2.onRobloxPlusButtonActivated = props.onRobloxPlusButtonActivated
    v2.robloxPlusDiscountPercentage = props.robloxPlusDiscountPercentage
    v2.isMonthlyPrice = if not FFlagLuaAppsEnablePromptVIPServerPurchase then nil else props.isMonthlyPrice
    v2.purchaseState = a1:getFlowState()
    v2.errorType = a1:getErrorType()
    v2.economicRestrictionError = props.economicRestrictionError
    v2.u13ConfirmType = a1:getU13ConfirmType()
    v2.purchaseVPCType = a1:getVPCModalType()
    v2.acceptControllerIcon = if not props.isGamepadEnabled then
        nil
    else
        "rbxasset://textures/ui/Controls/DesignSystem/ButtonA.png"
    v2.cancelControllerIcon = if not props.isGamepadEnabled then
        nil
    else
        "rbxasset://textures/ui/Controls/DesignSystem/ButtonB.png"
    v2.purchaseRobux = a1.dispatchFetchPurchaseWarning
    v2.acceptPurchaseWarning = a1.promptRobuxPurchase
    v2.openBuyRobux = props.openRobuxStore
    v2.showTermsOfUse = props.openTermsOfUse
    v2.openSecuritySettings = props.openSecuritySettings
    v2.cancelPurchase = props.endPurchase
    v2.flowComplete = props.endPurchase
    v2.onAnalyticEvent = props.onAnalyticEvent
    v2.eventPrefix = "InGame"
    local v3 = GetFFlagDisablePurchasePromptFunctionForMaquettes()
        and (getPaymentPlatform(v1.getPlatform())) == PaymentPlatform.Maquettes
    v2.isQuest = v3

    return createElement(RobuxUpsellFlow, v2)
end

return v1