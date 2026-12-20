-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.UnifiedPurchaseCompletionModal
-- Decompile time: 4.35 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Foundation = require(Parent_2.Foundation)
local ButtonVariant = require(Parent_2.Foundation).Enums.ButtonVariant
local FillBehavior = require(Parent_2.Foundation).Enums.FillBehavior
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local Sheet = Foundation.Sheet
local useTokens = Foundation.Hooks.useTokens
local useScaledValue = Foundation.Hooks.useScaledValue
local LoggingProtocol = require(Parent_2.LoggingProtocol)
local UnifiedProductPurchaseCompletionModalShownCounter = (require(Parent.Generic.Events.UnifiedPurchaseCompletionCounter)).UnifiedProductPurchaseCompletionModalShownCounter
local useLocalization = require(Parent_2.Localization).Hooks.useLocalization
local formatTextWithParams = require(Parent.Utility.formatTextWithParams)
local useFocusNavigationRefs = require(Parent.Generic.Hooks.useFocusNavigationRefs)
local useInitialButtonDisableDelay = require(Parent.Generic.Hooks.useInitialButtonDisableDelay)
local UNIFIED_PURCHASE_COMPLETION_MODAL_MIN_HEIGHT_PIXELS = (require(Parent.Generic.Constants)).UNIFIED_PURCHASE_COMPLETION_MODAL_MIN_HEIGHT_PIXELS

return function(a1)
    -- Line: 59
    -- upvalues: useLocalization (val), useFocusNavigationRefs (val), useInitialButtonDisableDelay (val)
    -- upvalues: useTokens (val), React (val), Foundation (val), LoggingProtocol (val)
    -- upvalues: UnifiedProductPurchaseCompletionModalShownCounter (val), formatTextWithParams (val), Sheet (val)
    -- upvalues: useScaledValue (val), UNIFIED_PURCHASE_COMPLETION_MODAL_MIN_HEIGHT_PIXELS (val), Text (val), View (val)
    -- upvalues: Icon (val), FillBehavior (val), ButtonVariant (val)
    -- types: a1: table
    local u3 = useLocalization({
        PurchaseCompleteTitle = "IAPExperience.PurchasePrompt.Title.PurchaseCompleted",
        PurchaseCompleteBody = "IAPExperience.PurchasePrompt.Body.PurchaseCompleted",
        ErrorTitle = "CoreScripts.PremiumModal.Title.Error",
        GenericErrorBody = "CoreScripts.PurchasePrompt.PurchaseFailed.UnknownFailureNoItemName",
        OkButtonText = "CoreScripts.PurchasePrompt.Button.OK",
        MultiItemPurchaseCompleteBody = "IAPExperience.PurchasePrompt.Body.PurchaseItemsSuccess",
    })
    local v1, v2 = useFocusNavigationRefs(a1.buttons.onClose, nil)
    local v3 = useInitialButtonDisableDelay()
    local v4 = useTokens()
    local v5, u21 = React.useState(Foundation.Enums.IconName.CircleCheck)

    React.useEffect(
        function()
            -- Line: 76
            -- upvalues: LoggingProtocol (upval), UnifiedProductPurchaseCompletionModalShownCounter (upval)
            LoggingProtocol.default:logRobloxTelemetryCounter(
                UnifiedProductPurchaseCompletionModalShownCounter,
                1,
                {}
            )
        end,
        {}
    )

    local useMemo = React.useMemo
    local v6 = {a1.title, a1.isError}
    local v7 = useMemo(
        function() -- Line: 80; upvalues: a1 (val), u3 (val)
            if a1.title then
                return a1.title
            end

            if a1.isError then
                return u3.ErrorTitle
            end

            return u3.PurchaseCompleteTitle
        end,
        v6
    )
    local useMemo_2 = React.useMemo
    local v8 = {a1.bodyText, a1.isError, a1.isMultiItem, a1.itemName}
    local v9 = useMemo_2(
        function() -- Line: 90; upvalues: a1 (val), u3 (val), formatTextWithParams (upval)
            if a1.bodyText then
                return a1.bodyText
            end

            if a1.isError then
                return u3.GenericErrorBody
            end

            if a1.isMultiItem then
                return u3.MultiItemPurchaseCompleteBody
            end

            return formatTextWithParams(
                u3.PurchaseCompleteBody,
                {ITEM_NAME = a1.itemName}
            )
        end,
        v8
    )
    local text = if not a1.buttons then
        u3.OkButtonText
    else
        if not a1.buttons.text then u3.OkButtonText else a1.buttons.text
    local useEffect_2 = React.useEffect
    local v10 = {a1.isError}

    useEffect_2(
        function() -- Line: 111; upvalues: a1 (val), u21 (val), Foundation (upval)
            if a1.isError then
                u21(Foundation.Enums.IconName.TriangleExclamation)
                return
            end

            u21(Foundation.Enums.IconName.CircleCheck)
        end,
        v10
    )

    local createElement = React.createElement
    local Root = Sheet.Root
    v10 = {preferCenterSheet = true}
    local onClose = if not a1.buttons.onClose then
        a1.buttons.onActivated
    else
        a1.buttons.onClose
    v10.onClose = onClose
    v10.snapPoints = {useScaledValue(UNIFIED_PURCHASE_COMPLETION_MODAL_MIN_HEIGHT_PIXELS), 0.8}
    v10.ref = if not v3 then v1 else nil

    return createElement(
        Root,
        v10,
        {
            Header = React.createElement(
                Sheet.Header,
                {},
                {
                    Title = React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-heading-small content-default text-align-x-left",
                            Text = v7,
                        }
                    ),
                }
            ),
            Content = React.createElement(
                Sheet.Content,
                {LayoutOrder = 2},
                {
                    Body = React.createElement(
                        View,
                        {
                            tag = "col gap-large auto-y size-full-0 align-x-center align-y-center padding-top-small",
                            LayoutOrder = 1,
                        },
                        {
                            Icon = React.createElement(
                                Icon,
                                {tag = "auto-xy", name = v5, size = v4.Size.Size_1200}
                            ),
                            Message = React.createElement(
                                Text,
                                {
                                    tag = "auto-xy text-body content-default text-align-x-left text-body-medium text-wrap",
                                    Text = v9,
                                }
                            ),
                        }
                    ),
                }
            ),
            Actions = React.createElement(
                Sheet.Actions,
                {LayoutOrder = 3},
                {
                    React.createElement(
                        Foundation.Button,
                        {
                            text = text,
                            onActivated = a1.buttons.onActivated,
                            fillBehavior = FillBehavior.Fill,
                            variant = ButtonVariant.Emphasis,
                            ref = v2,
                            isDisabled = v3,
                        }
                    ),
                }
            ),
        }
    )
end