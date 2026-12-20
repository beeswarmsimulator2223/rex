-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.PurchaseFlow.Subscription.SubscriptionPurchaseFlow
-- Decompile time: 6.84 ms

local HttpService = game:GetService("HttpService")
local Parent_3 = script.Parent
local Parent = Parent_3.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local getPartialPageModalMiddleContentWidth = require(Parent_2.UIBlox).App.Dialog.Modal.getPartialPageModalMiddleContentWidth
local SubscriptionPurchaseFlowState = require(Parent_3.SubscriptionPurchaseFlowState)
local Animator = require(Parent.Generic.Animator)
local PurchaseErrorPrompt = require(Parent.Generic.PurchaseErrorPrompt)
local SubscriptionPurchasePrompt = require(Parent.Subscription.SubscriptionPurchasePrompt)
local formatSubscriptionPurchaseEventData = require(Parent.Utility.formatSubscriptionPurchaseEventData)
local v1 = Roact.Component:extend(script.Name)
local Generic = Parent.Generic
local PurchaseFlowType = require(Generic.PurchaseFlowType)
local VerifiedParentalConsentDialog = (require(Parent_2.VerifiedParentalConsentDialog)).VerifiedParentalConsentDialog

function v1.init(a1) -- Line: 77; upvalues: HttpService (val)
    a1.state = {analyticId = HttpService:GenerateGUID(false)}
end

function v1.didUpdate(a1, a2, a3) -- Line: 83; types: a1: table, a2: table, a3: table
    if a2.purchaseState ~= a1.props.purchaseState then
        a1:reportPurchaseEvent("ViewShown")
    end
end

function v1:reportUserInput(a2) -- Line: 91; types: self: table, a2: string
    self:reportPurchaseEvent("UserInput", a2)
end

function v1:reportPurchaseEvent(a2, a3)
    -- Line: 95
    -- upvalues: formatSubscriptionPurchaseEventData (val), SubscriptionPurchaseFlowState (val)
    -- types: self: table, a2: string, a3: string?
    local props = self.props

    if not props.onAnalyticEvent then
        return
    end

    props.onAnalyticEvent("SubscriptionPurchase", (formatSubscriptionPurchaseEventData(self.state.analyticId, a2, SubscriptionPurchaseFlowState.toRawValue(props.purchaseState), a3, props.subscriptionProviderId, props.subscriptionId, props.name, props.description, props.period, props.priceTier, props.displayPrice)))
end

function v1.render(a1)
    -- Line: 119
    -- upvalues: getPartialPageModalMiddleContentWidth (val), Roact (val), Animator (val)
    -- upvalues: SubscriptionPurchaseFlowState (val), SubscriptionPurchasePrompt (val), PurchaseErrorPrompt (val)
    -- upvalues: PurchaseFlowType (val), VerifiedParentalConsentDialog (val)
    local props = a1.props
    local purchaseState = props.purchaseState

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
        {
            SubscriptionPurchasePromptAnimator = Roact.createElement(
                Animator,
                {
                    shouldAnimate = true,
                    shouldShow = purchaseState == SubscriptionPurchaseFlowState.PurchaseModal,
                    animateDown = (getPartialPageModalMiddleContentWidth(props.screenSize.X)) == 492,
                    renderChildren = function()
                        -- Line: 133
                        -- upvalues: Roact (upval), SubscriptionPurchasePrompt (upval), props (val), a1 (val)
                        return Roact.createElement(
                            SubscriptionPurchasePrompt,
                            {
                                name = props.name,
                                subscriptionProviderName = props.subscriptionProviderName,
                                displayPrice = props.displayPrice,
                                period = props.period,
                                disclaimerText = props.disclaimerText,
                                description = props.description,
                                itemIcon = props.itemIcon,
                                disablePurchase = props.disablePurchase,
                                disablePurchaseText = props.disablePurchaseText,
                                shouldUseNewModalDesign = props.shouldUseNewModalDesign,
                                isRobuxSubscription = props.isRobuxSubscription,
                                creatorName = props.creatorName,
                                creatorVerified = props.creatorVerified,
                                primaryPaymentMethod = props.primaryPaymentMethod,
                                secondaryPaymentMethod = props.secondaryPaymentMethod,
                                isTestingMode = props.isTestingMode,
                                screenSize = props.screenSize,
                                purchaseSubscriptionActivated = function(a1_2)
                                    -- Line: 155
                                    -- upvalues: a1 (upval), props (upval)
                                    -- types: a1_2: string
                                    a1:reportUserInput("Subscribe")
                                    props.purchaseSubscription(a1_2)

                                    if props.isTestingMode then
                                        props.flowComplete()
                                    end
                                end,
                                cancelPurchaseActivated = function() -- Line: 162; upvalues: a1 (upval), props (upval)
                                    a1:reportUserInput("Cancel")
                                    props.cancelPurchase()
                                end,
                                onReport = if not props.shouldUseNewModalDesign then nil else props.onReport,
                                onShare = if not props.shouldUseNewModalDesign then nil else props.onShare,
                            }
                        )
                    end,
                }
            ),
            PurchaseErrorPromptAnimator = Roact.createElement(
                Animator,
                {
                    shouldAnimate = true,
                    shouldShow = purchaseState == SubscriptionPurchaseFlowState.Error,
                    renderChildren = function()
                        -- Line: 174
                        -- upvalues: Roact (upval), PurchaseErrorPrompt (upval), props (val), PurchaseFlowType (upval)
                        -- upvalues: a1 (val)
                        return Roact.createElement(
                            PurchaseErrorPrompt,
                            {
                                screenSize = props.screenSize,
                                errorType = props.errorType,
                                economicRestrictionError = props.economicRestrictionError,
                                flowType = PurchaseFlowType.Subscription,
                                doneControllerIcon = props.acceptControllerIcon,
                                doneActivated = function() -- Line: 183; upvalues: a1 (upval), props (upval)
                                    a1:reportUserInput("Done")
                                    props.flowComplete()
                                end,
                            }
                        )
                    end,
                }
            ),
            PurchaseVPCPromptAnimator = Roact.createElement(
                Animator,
                {
                    shouldAnimate = true,
                    shouldShow = purchaseState == SubscriptionPurchaseFlowState.PurchaseVPCModal,
                    renderChildren = function()
                        -- Line: 193
                        -- upvalues: Roact (upval), VerifiedParentalConsentDialog (upval), props (val), a1 (val)
                        local createElement = Roact.createElement
                        local v1 = VerifiedParentalConsentDialog
                        local v2 = {
                            screenSize = props.screenSize,
                            isActionable = props.openSettingsPage ~= nil,
                            modalType = props.purchaseVPCType,
                        }
                        local openSettingsPage = props.openSettingsPage
                            and function() -- Line: 198; upvalues: a1 (upval), props (upval)
                                a1:reportUserInput("Confirm")
                                props.openSettingsPage()
                                props.flowComplete()
                            end
                        v2.onAction = openSettingsPage

                        function v2.onDismiss() -- Line: 203; upvalues: a1 (upval), props (upval)
                            a1:reportUserInput("Cancel")
                            props.cancelPurchase()
                        end

                        return createElement(v1, v2)
                    end,
                }
            ),
        }
    )
end

return v1