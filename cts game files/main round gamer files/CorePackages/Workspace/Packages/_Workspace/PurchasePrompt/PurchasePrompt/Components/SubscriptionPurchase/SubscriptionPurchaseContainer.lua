-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.SubscriptionPurchase.SubscriptionPurchaseContainer
-- Decompile time: 27.65 ms

local GuiService = game:GetService("GuiService")
local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Roact = require(Parent.PurchasePromptDeps).Roact
local React = require(Parent.React)
local ToastRodux = require(Parent.ToastRodux)
local CoreGui = game:GetService("CoreGui")

CoreGui:WaitForChild("RobloxGui")

local CoreScriptsRootProvider = require(Parent.CoreScriptsRoactCommon).CoreScriptsRootProvider
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local RequestType = require(PurchasePrompt.Enums.RequestType)
local completeRequest = require(PurchasePrompt.Thunks.completeRequest)
local launchSubscriptionPurchase = require(PurchasePrompt.Thunks.launchSubscriptionPurchase)
local sendEvent = require(PurchasePrompt.Thunks.sendEvent)
local connectToStore = require(PurchasePrompt.connectToStore)
local ExternalEventConnection = require(PurchasePrompt.Components.Connection.ExternalEventConnection)
local SubscriptionPurchaseOverlay = require(script.Parent.SubscriptionPurchaseOverlay)
local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage
local v1 = Roact.Component:extend(script.Name)
local GetFFlagEnableSubscriptionPurchaseToast = require(PurchasePrompt.Flags.GetFFlagEnableSubscriptionPurchaseToast)
local FFlagSetMenuOnPurchasePrompt = require(PurchasePrompt.Flags.FFlagSetMenuOnPurchasePrompt)

function v1.init(a1) -- Line: 34
    a1.state = {screenSize = Vector2.new(0, 0)}

    function a1.changeScreenSize(a1_2) -- Line: 39; upvalues: a1 (val)
        if a1.state.screenSize ~= a1_2.AbsoluteSize then
            a1:setState({screenSize = a1_2.AbsoluteSize})
        end
    end

    a1.savedSelectedCoreObject = nil

    function a1.endPurchase() -- Line: 47; upvalues: a1 (val)
        a1:restoreSelectedObject()
        a1.props.completeRequest()
    end
end

function v1:saveSelectedObject() -- Line: 53; upvalues: GuiService (val)
    self.savedSelectedCoreObject = GuiService.SelectedCoreObject
    GuiService.SelectedCoreObject = nil
end

function v1:restoreSelectedObject() -- Line: 58; upvalues: CoreGui (val), GuiService (val)
    if self.savedSelectedCoreObject == nil or self.savedSelectedCoreObject:IsDescendantOf(CoreGui) then
        GuiService.SelectedCoreObject = self.savedSelectedCoreObject
    end
end

function v1:createElement()
    -- Line: 65
    -- upvalues: Roact (val), SubscriptionPurchaseOverlay (val), ExternalEventConnection (val), GuiService (val)
    -- upvalues: FFlagSetMenuOnPurchasePrompt (val)
    local props = self.props
    local state = self.state

    self:saveSelectedObject()

    local PrimaryPaymentProviderType = nil
    local v1 = nil
    local subscriptionPurchaseInfo = props.subscriptionPurchaseInfo

    if subscriptionPurchaseInfo ~= nil then
        PrimaryPaymentProviderType = subscriptionPurchaseInfo.PrimaryPaymentProviderType
        v1 = if not subscriptionPurchaseInfo.AllPaymentProviderTypes then
            nil
        else
            subscriptionPurchaseInfo.AllPaymentProviderTypes[2]
    end

    local createElement = Roact.createElement
    local v2 = {Size = UDim2.new(1, 0, 1, 0)}
    v2[Roact.Change.AbsoluteSize] = self.changeScreenSize
    v2.BackgroundTransparency = 1

    return createElement(
        "Frame",
        v2,
        {
            Prompt = Roact.createElement(
                SubscriptionPurchaseOverlay,
                {
                    screenSize = state.screenSize,
                    promptState = props.promptState,
                    purchaseError = props.purchaseError,
                    economicRestrictionError = props.economicRestrictionError,
                    subscriptionId = props.subscriptionId,
                    name = props.subscriptionPurchaseInfo.Name,
                    subscriptionProviderId = props.subscriptionPurchaseInfo.SubscriptionProviderId,
                    subscriptionProviderName = props.subscriptionPurchaseInfo.SubscriptionProviderName,
                    priceTier = props.subscriptionPurchaseInfo.PriceTier,
                    displayPrice = props.subscriptionPurchaseInfo.DisplayPrice,
                    period = props.subscriptionPurchaseInfo.DisplaySubscriptionPeriod,
                    disclaimerText = props.subscriptionPurchaseInfo.DisclaimerText,
                    description = props.subscriptionPurchaseInfo.Description,
                    itemIcon = props.subscriptionPurchaseInfo.ImageUrl,
                    primaryPaymentMethod = PrimaryPaymentProviderType,
                    secondaryPaymentMethod = v1,
                    isGamepadEnabled = props.isGamepadEnabled,
                    isTestingMode = props.subscriptionPurchaseInfo.IsTestingMode,
                    promptSubscriptionPurchase = props.promptSubscriptionPurchase,
                    endPurchase = self.endPurchase,
                    onAnalyticEvent = props.onAnalyticEvent,
                    setCurrentToastMessage = props.setCurrentToastMessage,
                }
            ),
            ModalFix = Roact.createElement(
                "ImageButton",
                {BackgroundTransparency = 0, Modal = true, Size = UDim2.new(0, 0, 0, 0)}
            ),
            OnCoreGuiMenuOpened = Roact.createElement(
                ExternalEventConnection,
                {
                    event = GuiService.MenuOpened,
                    callback = function() -- Line: 121; upvalues: FFlagSetMenuOnPurchasePrompt (upval), self (val), props (val)
                        if FFlagSetMenuOnPurchasePrompt and self.menuOpenedBySelf then
                            self.menuOpenedBySelf = false
                            return
                        end

                        props.completeRequest()
                    end,
                }
            ),
        }
    )
end

function v1.render(a1)
    -- Line: 132
    -- upvalues: RequestType (val), FFlagSetMenuOnPurchasePrompt (val), GuiService (val), Roact (val)
    -- upvalues: CoreScriptsRootProvider (val), React (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    if a1.props.requestType ~= RequestType.Subscription then
        if FFlagSetMenuOnPurchasePrompt then
            GuiService:SetMenuIsOpen(false, "SubscriptionUpsellContainer")
        end

        return nil
    end

    local v1 = a1:createElement()

    if FFlagSetMenuOnPurchasePrompt then
        if v1 ~= nil then
            a1.menuOpenedBySelf = true
        end

        GuiService:SetMenuIsOpen(v1 ~= nil, "SubscriptionUpsellContainer")
    end

    return Roact.createElement(
        CoreScriptsRootProvider,
        {},
        {
            FocusNavigationCoreScriptsWrapper = React.createElement(
                FocusRoot,
                {
                    isIsolated = true,
                    isAutoFocusRoot = true,
                    surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
                },
                {SubscriptionPurchaseContainer = v1}
            ),
        }
    )
end

return (connectToStore(
    function(a1) -- Line: 159
        return {
            requestType = a1.promptRequest.requestType,
            promptState = a1.promptState,
            purchaseError = a1.purchaseError,
            economicRestrictionError = a1.economicRestrictionError,
            subscriptionPurchaseInfo = a1.subscriptionPurchaseInfo,
            subscriptionId = a1.promptRequest.id,
            isGamepadEnabled = a1.gamepadEnabled,
        }
    end,
    function(a1)
        -- Line: 171
        -- upvalues: launchSubscriptionPurchase (val), completeRequest (val), sendEvent (val)
        -- upvalues: GetFFlagEnableSubscriptionPurchaseToast (val), SetCurrentToastMessage (val)
        return {
            promptSubscriptionPurchase = function(a1_2) -- Line: 173; upvalues: a1 (val), launchSubscriptionPurchase (upval)
                return a1(launchSubscriptionPurchase(a1_2))
            end,
            completeRequest = function() -- Line: 176; upvalues: a1 (val), completeRequest (upval)
                return a1(completeRequest())
            end,
            onAnalyticEvent = function(a1_2, a2) -- Line: 179; upvalues: a1 (val), sendEvent (upval)
                return a1(sendEvent(a1_2, a2))
            end,
            setCurrentToastMessage = if not GetFFlagEnableSubscriptionPurchaseToast() then
                nil
            else
                function(a1_2) -- Line: 183; upvalues: a1 (val), SetCurrentToastMessage (upval)
                    a1(SetCurrentToastMessage(a1_2))
                end,
        }
    end
)(v1))