-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.ShopErrorDialog
-- Decompile time: 2.27 ms

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum

return function(a1)
    -- Line: 23
    -- upvalues: useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), React (val), Dialog (val)
    -- upvalues: DialogSize (val), ButtonVariant (val)
    -- types: a1: table
    return React.createElement(
        Dialog.Root,
        {
            hasBackdrop = true,
            disablePortal = false,
            ref = useFocusRoot({
                isAutoFocusRoot = true,
                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            }),
            size = DialogSize.Medium,
            onClose = a1.onClose,
        },
        {
            Title = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = a1.title}
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    BodyText = React.createElement(
                        Dialog.Text,
                        {Text = a1.body}
                    ),
                }
            ),
            Actions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            text = a1.actionText,
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.onAction,
                        },
                    },
                }
            ),
        }
    )
end