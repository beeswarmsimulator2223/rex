-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.Upsells.ParentalRequest.VPCErrorScreen
-- Decompile time: 7.71 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local vpcErrorScreenStrings = require(AmpUpsell.Common.LocalizationStrings).vpcErrorScreenStrings
local getRetryBehaviorFromErrorCodeAndRetryNum = require(AmpUpsell.Common.VPCErrorUtils).getRetryBehaviorFromErrorCodeAndRetryNum
local getStringsFromErrorCodeAndRetryNum = require(AmpUpsell.Common.VPCErrorUtils).getStringsFromErrorCodeAndRetryNum
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local UIBlox = require(Parent.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Cryo = require(Parent.Cryo)
local VPCRetryBehaviorEnum = (require(AmpUpsell.Common.Enums)).VPCRetryBehaviorEnum
local GetFFlagEnableVPCUpsellFoundationDialogHardening = require(AmpUpsell.Flags.GetFFlagEnableVPCUpsellFoundationDialogHardening)
local GetShouldUseFoundationUIVPCUpsell = require(AmpUpsell.Flags.GetShouldUseFoundationUIVPCUpsell)
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant

local function selectScreenSize(a1) -- Line: 38
    return a1.ScreenSize
end

return function(a1)
    -- Line: 42
    -- upvalues: useSelector (val), selectScreenSize (val), GetShouldUseFoundationUIVPCUpsell (val)
    -- upvalues: getRetryBehaviorFromErrorCodeAndRetryNum (val), getStringsFromErrorCodeAndRetryNum (val)
    -- upvalues: useLocalization (val), Cryo (val), vpcErrorScreenStrings (val), VPCRetryBehaviorEnum (val)
    -- upvalues: ButtonVariant (val), ButtonType (val), React (val), Dialog (val), DialogSize (val)
    -- upvalues: GetFFlagEnableVPCUpsellFoundationDialogHardening (val), InteractiveAlert (val)
    -- types: a1: table
    local errorCode = a1.errorCode
    local onRetryAmp = a1.onRetryAmp
    local onRetryVPC = a1.onRetryVPC
    local onCancel = a1.onCancel
    local onSuccess = a1.onSuccess
    local retryNum = a1.retryNum
    local v1 = useSelector(selectScreenSize)
    local disablePortal = if not a1.disablePortal then false else a1.disablePortal
    local v2 = GetShouldUseFoundationUIVPCUpsell(if not a1.isInExperienceEntry then false else a1.isInExperienceEntry)
    local v3 = getRetryBehaviorFromErrorCodeAndRetryNum(errorCode, retryNum)
    local v4 = getStringsFromErrorCodeAndRetryNum(errorCode, retryNum)
    local join = Cryo.Dictionary.join
    local v5 = {titleText = v4.title, bodyText = v4.body}
    local v6 = useLocalization(join(vpcErrorScreenStrings, v5))
    local v7 = {}
    local v8 = {}

    if v3 == VPCRetryBehaviorEnum.RetryVPC or v3 == VPCRetryBehaviorEnum.RetryAMP then
        v5 = if v3 ~= VPCRetryBehaviorEnum.RetryVPC then onRetryAmp else onRetryVPC

        if not v2 then
            v7 = {
                {
                    buttonType = ButtonType.Secondary,
                    props = {onActivated = onCancel, text = v6.cancelButton},
                },
                {
                    buttonType = ButtonType.PrimarySystem,
                    props = {onActivated = v5, text = v6.retryButton},
                },
            }
        else
            v8 = {
                {
                    text = v6.cancelButton,
                    variant = ButtonVariant.Standard,
                    onActivated = onCancel,
                },
                {
                    text = v6.retryButton,
                    variant = ButtonVariant.Emphasis,
                    onActivated = v5,
                },
            }
        end
    elseif v3 ~= VPCRetryBehaviorEnum.Success then
        if not v2 then
            v7 = {
                {
                    buttonType = ButtonType.PrimarySystem,
                    props = {onActivated = onCancel, text = v6.okButton},
                },
            }
        else
            v8 = {
                {
                    text = v6.okButton,
                    variant = ButtonVariant.Standard,
                    onActivated = onCancel,
                },
            }
        end
    elseif not v2 then
        v7 = {
            {
                buttonType = ButtonType.PrimarySystem,
                props = {onActivated = onSuccess, text = v6.okButton},
            },
        }
    else
        v8 = {
            {
                text = v6.okButton,
                variant = ButtonVariant.Standard,
                onActivated = onSuccess,
            },
        }
    end

    if v2 then
        return React.createElement(
            Dialog.Root,
            {
                size = DialogSize.Small,
                onClose = a1.onClose or onCancel,
                disablePortal = disablePortal,
                hasBackdrop = not not GetFFlagEnableVPCUpsellFoundationDialogHardening(),
            },
            {
                DialogTitle = React.createElement(
                    Dialog.Title,
                    {text = v6.titleText}
                ),
                DialogContent = React.createElement(
                    Dialog.Content,
                    {LayoutOrder = 2},
                    {
                        DialogText = React.createElement(
                            Dialog.Text,
                            {Text = v6.bodyText}
                        ),
                    }
                ),
                DialogActions = React.createElement(
                    Dialog.Actions,
                    {LayoutOrder = 3, actions = v8}
                ),
            }
        )
    end

    return React.createElement(
        InteractiveAlert,
        {
            anchorPoint = Vector2.new(0.5, 0.5),
            position = UDim2.new(0.5, 0, 0.5, 0),
            screenSize = v1,
            title = v6.titleText,
            bodyText = v6.bodyText,
            buttonStackInfo = {buttons = v7},
        }
    )
end