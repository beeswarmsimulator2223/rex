-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.Upsells.ParentalRequest.VPCConfirmationScreen
-- Decompile time: 4.68 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local UIBlox = require(Parent.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Cryo = require(Parent.Cryo)
local GetFFlagEnableVPCUpsellFoundationDialogHardening = require(AmpUpsell.Flags.GetFFlagEnableVPCUpsellFoundationDialogHardening)
local GetShouldUseFoundationUIVPCUpsell = require(AmpUpsell.Flags.GetShouldUseFoundationUIVPCUpsell)
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant

local function selectScreenSize(a1) -- Line: 28
    return a1.ScreenSize
end

return function(a1)
    -- Line: 32
    -- upvalues: useSelector (val), selectScreenSize (val), GetShouldUseFoundationUIVPCUpsell (val)
    -- upvalues: useLocalization (val), Cryo (val), React (val), Dialog (val), DialogSize (val)
    -- upvalues: GetFFlagEnableVPCUpsellFoundationDialogHardening (val), ButtonVariant (val), InteractiveAlert (val)
    -- upvalues: ButtonType (val)
    -- types: a1: table
    local onAck = a1.onAck
    local v1 = useSelector(selectScreenSize)
    local messageStrings = a1.messageStrings
    local parentEmails = a1.parentEmails
    local disablePortal = if not a1.disablePortal then false else a1.disablePortal
    local v2 = GetShouldUseFoundationUIVPCUpsell(if not a1.isInExperienceEntry then false else a1.isInExperienceEntry)
    local v3 = if #parentEmails ~= 1 then
        useLocalization(
            Cryo.Dictionary.join(
                messageStrings,
                {bodyText = messageStrings.multipleParentsBody}
            )
        )
    else
        useLocalization(
            Cryo.Dictionary.join(
                messageStrings,
                {bodyText = {messageStrings.oneParentBody, parentEmail = parentEmails[1]}}
            )
        )

    if v2 then
        return React.createElement(
            Dialog.Root,
            {
                size = DialogSize.Small,
                onClose = a1.onClose or onAck,
                disablePortal = disablePortal,
                hasBackdrop = not not GetFFlagEnableVPCUpsellFoundationDialogHardening(),
            },
            {
                DialogTitle = React.createElement(
                    Dialog.Title,
                    {text = v3.title}
                ),
                DialogContent = React.createElement(
                    Dialog.Content,
                    {LayoutOrder = 2},
                    {
                        DialogText = React.createElement(
                            Dialog.Text,
                            {Text = v3.bodyText}
                        ),
                    }
                ),
                DialogActions = React.createElement(
                    Dialog.Actions,
                    {
                        LayoutOrder = 3,
                        actions = {
                            {
                                text = v3.buttonText,
                                variant = ButtonVariant.Standard,
                                onActivated = onAck,
                            },
                        },
                    }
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
            title = v3.title,
            bodyText = v3.bodyText,
            buttonStackInfo = {
                buttons = {
                    {
                        buttonType = ButtonType.PrimarySystem,
                        props = {onActivated = onAck, text = v3.buttonText},
                    },
                },
            },
        }
    )
end