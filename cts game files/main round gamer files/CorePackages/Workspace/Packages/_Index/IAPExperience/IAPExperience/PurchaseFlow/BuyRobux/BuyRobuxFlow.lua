-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.PurchaseFlow.BuyRobux.BuyRobuxFlow
-- Decompile time: 7.51 ms

local HttpService = game:GetService("HttpService")
local Parent_3 = script.Parent
local Parent = Parent_3.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local BuyRobuxFlowState = require(Parent_3.BuyRobuxFlowState)
local Constants = require(Parent.Generic.Constants)
local LoadingOverlay = require(Parent.Generic.LoadingOverlay)
local LoadingOverlayState = require(Parent.Generic.LoadingOverlayState)
local BuyRobuxPage = require(Parent.BuyRobux.BuyRobuxPage)
local PurchaseErrorPrompt = require(Parent.Generic.PurchaseErrorPrompt)
local U13ConfirmPrompt = require(Parent.Generic.U13ConfirmPrompt)
local getModalShownEventData = require(Parent.Utility.getModalShownEventData)
local getUserInputEventData = require(Parent.Utility.getUserInputEventData)
local VerifiedParentalConsentDialog = (require(Parent_2.VerifiedParentalConsentDialog)).VerifiedParentalConsentDialog
local v1 = Roact.Component:extend(script.Name)

function v1.init(a1) -- Line: 62; upvalues: HttpService (val)
    local v1 = {}
    local analyticId = if not a1.props.analyticId then
        HttpService:GenerateGUID(false)
    else
        a1.props.analyticId
    v1.analyticId = analyticId
    a1.state = v1
end

function v1.didUpdate(a1, a2, a3) -- Line: 68; types: a1: table, a2: table, a3: table
    local props = a1.props

    if a2.purchaseState ~= props.purchaseState then
        a1:reportModalShown()
        a1:dispatchAndRenderModal(props)
    end
end

function v1.dispatchAndRenderModal(a1, a2)
    -- Line: 78
    -- upvalues: BuyRobuxFlowState (val), Constants (val), Roact (val), PurchaseErrorPrompt (val)
    -- upvalues: U13ConfirmPrompt (val), VerifiedParentalConsentDialog (val)
    -- types: a1: table, a2: table
    if a2.purchaseState == BuyRobuxFlowState.Error then
        a2.dispatchCentralOverlay(
            Constants.CENTRAL_OVERLAY_TYPE_ANIMATOR,
            {
                shouldAnimate = a2.shouldAnimate,
                shouldShow = a2.purchaseState == BuyRobuxFlowState.Error,
                renderChildren = function() -- Line: 83; upvalues: Roact (upval), PurchaseErrorPrompt (upval), a2 (val), a1 (val)
                    return Roact.createElement(
                        PurchaseErrorPrompt,
                        {
                            screenSize = a2.screenSize,
                            errorType = a2.errorType,
                            economicRestrictionError = a2.economicRestrictionError,
                            doneControllerIcon = a2.acceptControllerIcon,
                            doneActivated = function() -- Line: 92; upvalues: a1 (upval), a2 (upval)
                                a1:reportUserInput("Done")
                                a2.flowComplete()
                                a2.dispatchCentralOverlay()
                            end,
                        }
                    )
                end,
            }
        )
        return
    end

    if a2.purchaseState == BuyRobuxFlowState.PurchaseWarning then
        a2.dispatchCentralOverlay(
            Constants.CENTRAL_OVERLAY_TYPE_ANIMATOR,
            {
                shouldAnimate = a2.shouldAnimate,
                shouldShow = a2.purchaseState == BuyRobuxFlowState.PurchaseWarning,
                renderChildren = function() -- Line: 107; upvalues: Roact (upval), U13ConfirmPrompt (upval), a2 (val), a1 (val)
                    return Roact.createElement(
                        U13ConfirmPrompt,
                        {
                            screenSize = a2.screenSize,
                            modalType = a2.u13ConfirmType,
                            doneActivated = function() -- Line: 113; upvalues: a1 (upval), a2 (upval)
                                a1:reportUserInput("Confirm")
                                a2.acceptPurchaseWarning()
                                a2.dispatchCentralOverlay()
                            end,
                            cancelActivated = function() -- Line: 118; upvalues: a1 (upval), a2 (upval)
                                a1:reportUserInput("Cancel")
                                a2.cancelPurchase()
                                a2.dispatchCentralOverlay()
                            end,
                        }
                    )
                end,
            }
        )
        return
    end

    if a2.purchaseState == BuyRobuxFlowState.PurchaseVPC then
        a2.dispatchCentralOverlay(
            Constants.CENTRAL_OVERLAY_TYPE_ANIMATOR,
            {
                shouldAnimate = a2.shouldAnimate,
                shouldShow = a2.purchaseState == BuyRobuxFlowState.PurchaseVPC,
                renderChildren = function()
                    -- Line: 133
                    -- upvalues: Roact (upval), VerifiedParentalConsentDialog (upval), a2 (val), a1 (val)
                    return Roact.createElement(
                        VerifiedParentalConsentDialog,
                        {
                            isActionable = false,
                            screenSize = a2.screenSize,
                            modalType = a2.purchaseVPCType,
                            onDismiss = function() -- Line: 138; upvalues: a1 (upval), a2 (upval)
                                a1:reportUserInput("Close")
                                a2.flowComplete()
                                a2.dispatchCentralOverlay()
                            end,
                        }
                    )
                end,
            }
        )
    end
end

function v1:reportModalShown() -- Line: 149; upvalues: getModalShownEventData (val), BuyRobuxFlowState (val)
    local props = self.props
    local state = self.state

    if not self.props.onAnalyticEvent then
        return
    end

    props.onAnalyticEvent("UserPurchaseFlow", (getModalShownEventData(state.analyticId, "", "BuyRobux", BuyRobuxFlowState.toRawValue(props.purchaseState))))
end

function v1:reportUserInput(a2)
    -- Line: 163
    -- upvalues: getUserInputEventData (val), BuyRobuxFlowState (val)
    -- types: self: table, a2: string
    local props = self.props
    local state = self.state

    if not self.props.onAnalyticEvent then
        return
    end

    props.onAnalyticEvent("UserPurchaseFlow", (getUserInputEventData(state.analyticId, "", "BuyRobux", BuyRobuxFlowState.toRawValue(props.purchaseState), a2)))
end

function v1.purchaseStateToOverlayState(a1, a2)
    -- Line: 182
    -- upvalues: BuyRobuxFlowState (val), LoadingOverlayState (val)
    if a2 == BuyRobuxFlowState.Loading then
        return LoadingOverlayState.Loading
    end

    if a2 == BuyRobuxFlowState.RobuxPurchasePending then
        return LoadingOverlayState.PurchasingRobux
    end

    if a2 == BuyRobuxFlowState.RobuxGrantPending then
        return LoadingOverlayState.WaitingForRobux
    end

    if a2 == BuyRobuxFlowState.PurchaseWarning or a2 == BuyRobuxFlowState.None then
        return LoadingOverlayState.None
    end

    return nil
end

function v1.render(a1)
    -- Line: 198
    -- upvalues: Roact (val), BuyRobuxPage (val), BuyRobuxFlowState (val), LoadingOverlay (val)
    local props = a1.props
    local state = a1.state
    local purchaseState = props.purchaseState
    local v1 = a1:purchaseStateToOverlayState(props.purchaseState)

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
        {
            BuyRobuxFrame = Roact.createElement(
                BuyRobuxPage,
                {
                    showCloseButton = props.showCloseButton,
                    showBackground = props.showBackground,
                    isConsoleSize = props.isConsoleSize,
                    robuxBalance = props.robuxBalance,
                    robuxPackages = props.robuxPackages,
                    robuxPackageActivated = function(a1_2) -- Line: 217; upvalues: a1 (val), props (val); types: a1_2: string
                        a1:reportUserInput("Confirm")
                        props.purchaseRobux(a1_2)
                    end,
                    onPageClose = props.onPageClose,
                    hasNativePurchaseSucceeded = purchaseState == BuyRobuxFlowState.Succeed,
                    shouldAnimate = props.shouldAnimate,
                    analyticId = state.analyticId,
                    onAnalyticEvent = props.onAnalyticEvent,
                }
            ),
            LoadingOverlay = Roact.createElement(
                LoadingOverlay,
                {shouldAnimate = false, showOverlay = v1 ~= nil, loadingState = v1}
            ),
        }
    )
end

return v1