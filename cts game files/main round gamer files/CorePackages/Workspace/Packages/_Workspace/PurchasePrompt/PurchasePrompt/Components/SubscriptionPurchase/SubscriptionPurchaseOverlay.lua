-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.SubscriptionPurchase.SubscriptionPurchaseOverlay
-- Decompile time: 8.79 ms

game:GetService("ContextActionService")

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local PurchasePromptDeps = require(Parent.PurchasePromptDeps)
local ToastRodux = require(Parent.ToastRodux)
local PromptState = require(PurchasePrompt.Enums.PromptState)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)

game:GetService("CoreGui"):WaitForChild("RobloxGui")

local RobloxTranslator = require(Parent.RobloxTranslator)
local Roact = PurchasePromptDeps.Roact
local ToastType = ToastRodux.Enums.ToastType
local IAPExperience = PurchasePromptDeps.IAPExperience
local SubscriptionPurchaseFlow = IAPExperience.PurchaseFlow.SubscriptionPurchaseFlow
local SubscriptionPurchaseFlowState = IAPExperience.PurchaseFlow.SubscriptionPurchaseFlowState
local PurchaseErrorType = IAPExperience.PurchaseFlow.PurchaseErrorType
local VPCModalType = require(PurchasePrompt.Enums.VPCModalType)
local GetFFlagEnableSubscriptionPurchaseToast = require(PurchasePrompt.Flags.GetFFlagEnableSubscriptionPurchaseToast)
local GetFFlagEnableVpcForInExperienceSubscriptionPurchase = require(PurchasePrompt.Flags.GetFFlagEnableVpcForInExperienceSubscriptionPurchase)
local v1 = Roact.PureComponent:extend(script.Name)

function v1.init(a1) -- Line: 63; upvalues: PromptState (val)
    function a1.confirmButtonPressed() -- Line: 64; upvalues: a1 (val), PromptState (upval)
        local props = a1.props
        local promptState = props.promptState

        if promptState == PromptState.PromptSubscriptionPurchase then
            props.promptSubscriptionPurchase()
            return
        end

        if promptState == PromptState.PurchaseComplete then
            props.endPurchase()
            return
        end

        if promptState ~= PromptState.Error then
            return
        end

        props.endPurchase()
    end

    function a1.cancelButtonPressed() -- Line: 80; upvalues: a1 (val)
        a1.props.endPurchase()
    end
end

function v1:getFlowState()
    -- Line: 87
    -- upvalues: PromptState (val), SubscriptionPurchaseFlowState (val)
    -- upvalues: GetFFlagEnableVpcForInExperienceSubscriptionPurchase (val), PurchaseError (val)
    local props = self.props
    local promptState = props.promptState

    if promptState == PromptState.PromptSubscriptionPurchase then
        return SubscriptionPurchaseFlowState.PurchaseModal
    end

    if promptState ~= PromptState.Error then
        return SubscriptionPurchaseFlowState.None
    end

    if GetFFlagEnableVpcForInExperienceSubscriptionPurchase()
        and props.purchaseError == PurchaseError.VpcRequired then
        return SubscriptionPurchaseFlowState.PurchaseVPCModal
    end

    return SubscriptionPurchaseFlowState.Error
end

function v1:getErrorType() -- Line: 106; upvalues: PurchaseError (val), PurchaseErrorType (val)
    local props = self.props

    if props.purchaseError == PurchaseError.AlreadySubscribed then
        return PurchaseErrorType.AlreadySubscribed
    end

    if props.purchaseError == PurchaseError.SubscriptionExceededUserSpendLimit then
        return PurchaseErrorType.SubscriptionExceededUserSpendLimit
    end

    if props.purchaseError == PurchaseError.SubscriptionUnsupportedLocale then
        return PurchaseErrorType.SubscriptionUnsupportedLocale
    end

    if props.purchaseError == PurchaseError.RestrictedUser then
        return PurchaseErrorType.RestrictedUser
    end

    if props.purchaseError == PurchaseError.SubscriptionPurchasePlatformNotSupported then
        return PurchaseErrorType.SubscriptionPurchasePlatformNotSupported
    end

    if props.purchaseError == PurchaseError.SubscriptionInvalidSaleLocation then
        return PurchaseErrorType.SubscriptionInvalidSaleLocation
    end

    if props.purchaseError == PurchaseError.SubscriptionNotForSale then
        return PurchaseErrorType.SubscriptionNotForSale
    end

    if props.purchaseError == PurchaseError.VpcRequired then
        return PurchaseErrorType.VpcRequired
    end

    if props.purchaseError == PurchaseError.ExceedParentalSpendLimit then
        return PurchaseErrorType.ExceedParentalSpendLimit
    end

    if props.purchaseError == PurchaseError.EconomicRestriction then
        return PurchaseErrorType.EconomicRestriction
    end

    return PurchaseErrorType.Unknown
end

function v1.getVPCModalType(a1, a2) -- Line: 134; upvalues: SubscriptionPurchaseFlowState (val), VPCModalType (val)
    if a2 == SubscriptionPurchaseFlowState.PurchaseVPCModal then
        return VPCModalType.toRawValue(VPCModalType.EnablePurchase)
    end

    return VPCModalType.toRawValue(VPCModalType.None)
end

function v1.render(a1) -- Line: 141; upvalues: Roact (val), SubscriptionPurchaseFlow (val)
    local props = a1.props
    local v1 = a1:getFlowState()

    return Roact.createElement(
        SubscriptionPurchaseFlow,
        {
            eventPrefix = "InGame",
            screenSize = props.screenSize,
            purchaseState = v1,
            errorType = a1:getErrorType(),
            economicRestrictionError = props.economicRestrictionError,
            purchaseVPCType = a1:getVPCModalType(v1),
            subscriptionId = props.subscriptionId,
            name = props.name,
            subscriptionProviderId = props.subscriptionProviderId,
            subscriptionProviderName = props.subscriptionProviderName,
            priceTier = props.priceTier,
            displayPrice = props.displayPrice,
            period = props.period,
            disclaimerText = props.disclaimerText,
            description = props.description,
            itemIcon = props.itemIcon,
            primaryPaymentMethod = props.primaryPaymentMethod,
            secondaryPaymentMethod = props.secondaryPaymentMethod,
            acceptControllerIcon = if not props.isGamepadEnabled then
                nil
            else
                "rbxasset://textures/ui/Controls/DesignSystem/ButtonA.png",
            isTestingMode = props.isTestingMode,
            purchaseSubscription = props.promptSubscriptionPurchase,
            cancelPurchase = props.endPurchase,
            flowComplete = props.endPurchase,
            onAnalyticEvent = props.onAnalyticEvent,
        }
    )
end

function v1.didUpdate(a1)
    -- Line: 183
    -- upvalues: GetFFlagEnableSubscriptionPurchaseToast (val), SubscriptionPurchaseFlowState (val)
    -- upvalues: PurchaseErrorType (val), RobloxTranslator (val), ToastType (val)
    if GetFFlagEnableSubscriptionPurchaseToast() then
        local v1 = a1:getFlowState()
        local v2 = a1:getErrorType()

        if v1 == SubscriptionPurchaseFlowState.Error and v2 == PurchaseErrorType.Unknown then
            a1.props.setCurrentToastMessage({
                toastTitle = RobloxTranslator:FormatByKey("Feature.Subscription.Error.GenericSubscribeError"),
                toastType = ToastType.NetworkingError,
            })

            a1.props.endPurchase()
        end
    end
end

return v1