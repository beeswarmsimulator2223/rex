-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.UnifiedPurchaseCompletionModalV2
-- Decompile time: 6.24 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Foundation = require(Parent_2.Foundation)
local ButtonVariant = require(Parent_2.Foundation).Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local Orientation = Foundation.Enums.Orientation
local useTokens = Foundation.Hooks.useTokens
local LoggingProtocol = require(Parent_2.LoggingProtocol)
local UnifiedProductPurchaseCompletionModalShownCounter = require(Parent.Generic.Events.UnifiedPurchaseCompletionCounter).UnifiedProductPurchaseCompletionModalShownCounter
local useLocalization = require(Parent_2.Localization).Hooks.useLocalization
local formatTextWithParams = require(Parent.Utility.formatTextWithParams)
local useFocusNavigationRefs = require(Parent.Generic.Hooks.useFocusNavigationRefs)
local PlayXlarge = if not require(Parent_2.SharedFlags).FFlagEnableLargerLaunchAfterPurchasePlayIcon then
    IconName.PlaySmall
else
    IconName.PlayXlarge

return function(a1)
    -- Line: 60
    -- upvalues: useLocalization (val), useFocusNavigationRefs (val), useTokens (val), React (val), Foundation (val)
    -- upvalues: LoggingProtocol (val), UnifiedProductPurchaseCompletionModalShownCounter (val)
    -- upvalues: formatTextWithParams (val), Dialog (val), DialogSize (val), View (val), Icon (val), Text (val)
    -- upvalues: Orientation (val), PlayXlarge (val), ButtonVariant (val)
    -- types: a1: table
    local u27
    local u3 = useLocalization({
        PurchaseCompleteTitle = "IAPExperience.PurchasePrompt.Title.PurchaseCompleted",
        PurchaseCompleteBody = "IAPExperience.PurchasePrompt.Body.PurchaseCompleted",
        ErrorTitle = "CoreScripts.PremiumModal.Title.Error",
        GenericErrorBody = "CoreScripts.PurchasePrompt.PurchaseFailed.UnknownFailureNoItemName",
        OkButtonText = "CoreScripts.PurchasePrompt.Button.OK",
        MultiItemPurchaseCompleteBody = "IAPExperience.PurchasePrompt.Body.PurchaseItemsSuccess",
    })
    local v1, v2 = useFocusNavigationRefs(a1.buttons.onClose or a1.buttons.onActivated, nil)
    local v3 = v1
    local v4 = v2
    v1 = useTokens()
    v2, u27 = React.useState(Foundation.Enums.IconName.CircleCheck)
    local v5 = false

    if a1.enableLaunchAfterPurchase == true then
        v5 = not a1.isError
    end

    local u38 = React.useRef(a1.buttons.onShown)
    u38.current = a1.buttons.onShown

    React.useEffect(
        function()
            -- Line: 82
            -- upvalues: LoggingProtocol (upval), UnifiedProductPurchaseCompletionModalShownCounter (upval), u38 (val)
            LoggingProtocol.default:logRobloxTelemetryCounter(
                UnifiedProductPurchaseCompletionModalShownCounter,
                1,
                {}
            )

            if u38.current then
                u38.current()
            end
        end,
        {}
    )

    local useMemo = React.useMemo
    local v6 = {a1.title, a1.isError}
    local v7 = useMemo(
        function() -- Line: 89; upvalues: a1 (val), u3 (val)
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
        function() -- Line: 99; upvalues: a1 (val), u3 (val), formatTextWithParams (upval)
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
                {ITEM_NAME = a1.itemName or ""}
            )
        end,
        v8
    )
    local useEffect_2 = React.useEffect
    local v10 = {a1.isError}

    useEffect_2(
        function() -- Line: 113; upvalues: a1 (val), u27 (val), Foundation (upval)
            if a1.isError then
                u27(Foundation.Enums.IconName.TriangleExclamation)
                return
            end

            u27(Foundation.Enums.IconName.CircleCheck)
        end,
        v10
    )

    local createElement = React.createElement
    local Root = Dialog.Root
    v10 = {closeOnClickOutside = true, disablePortal = false, size = DialogSize.Medium}
    local onClose_2 = if not a1.buttons.onClose then
        a1.buttons.onActivated
    else
        a1.buttons.onClose
    v10.onClose = onClose_2
    v10.ref = v3
    local v11 = {
        DialogTitle = React.createElement(
            Dialog.Title,
            {text = v7}
        ),
    }
    local createElement_3 = React.createElement
    local Content = Dialog.Content
    local v12 = {
        Body = React.createElement(
            View,
            {tag = "col gap-large auto-y size-full-0 align-x-center align-y-center padding-top-small"},
            {
                DialogIcon = React.createElement(
                    Icon,
                    {tag = "auto-xy", name = v2, size = v1.Size.Size_1200}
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
    v11.DialogContent = createElement_3(Content, nil, v12)
    local createElement_7 = React.createElement
    local Actions = Dialog.Actions
    local v13 = {orientation = Orientation.Horizontal}

    if not v5 then
        v12 = {}
        local v14 = {isDisabled = false}
        local text = if not a1.buttons then
            u3.OkButtonText
        else
            if not a1.buttons.text then u3.OkButtonText else a1.buttons.text
        v14.text = text
        v14.variant = ButtonVariant.Emphasis
        v14.onActivated = a1.buttons.onActivated
        v14.ref = v4
        v12[1] = v14
    else
        v12 = {
            {
                isDisabled = false,
                icon = PlayXlarge,
                variant = ButtonVariant.Emphasis,
                onActivated = a1.buttons.onActivated,
                ref = v4,
            },
        }
    end

    v13.actions = v12
    v11.DialogActions = createElement_7(Actions, v13)

    return createElement(Root, v10, v11)
end