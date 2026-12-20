-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountSettingsEntryPoints.AccountSettingsEntryPoints.LeaveRobloxDialog
-- Decompile time: 2.80 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local translate = require(Parent_2.translate)
local Dialog = Foundation.Dialog
local ButtonVariant = Foundation.Enums.ButtonVariant
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior

return function(a1)
    -- Line: 24
    -- upvalues: useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), useDefaultFocusBehavior (val)
    -- upvalues: translate (val), ButtonVariant (val), React (val), Dialog (val)
    -- types: a1: table
    local v1, v2 = useDefaultFocusBehavior(
        (useFocusRoot({
            isAutoFocusRoot = true,
            shouldRestoreFocus = false,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        }))
    )
    return React.createElement(
        Dialog.Root,
        {
            hasBackdrop = true,
            disablePortal = false,
            testId = "--account-settings-leave-roblox-dialog",
            ref = v2,
            onClose = a1.onCancel,
        },
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {text = translate("Feature.GameDetails.Message.LeavingRobloxTitle")}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                {LayoutOrder = 1},
                {
                    DialogText = React.createElement(
                        Dialog.Text,
                        {Text = translate("Feature.GameDetails.Message.ExternalLinkWarning")}
                    ),
                }
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 2,
                    actions = {
                        {
                            text = translate("Feature.GamePage.LabelCancelField"),
                            variant = ButtonVariant.Standard,
                            onActivated = a1.onCancel,
                        },
                        {
                            text = translate("Feature.GameDetails.Action.Continue"),
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.onContinue,
                            ref = v1,
                        },
                    },
                }
            ),
        }
    )
end