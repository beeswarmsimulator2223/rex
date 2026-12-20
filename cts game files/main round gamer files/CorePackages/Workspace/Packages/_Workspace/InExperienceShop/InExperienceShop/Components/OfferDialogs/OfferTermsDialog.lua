-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.OfferDialogs.OfferTermsDialog
-- Decompile time: 2.36 ms

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.InExperienceOffers)

local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant

return function(a1)
    -- Line: 22
    -- upvalues: React (val), Dialog (val), DialogSize (val), ButtonVariant (val)
    -- types: a1: table
    local terms = a1.terms
    return React.createElement(
        Dialog.Root,
        {
            hasBackdrop = true,
            disablePortal = false,
            size = DialogSize.Medium,
            onClose = a1.onClose,
        },
        {
            Title = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = terms.title}
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    BodyText = React.createElement(
                        Dialog.Text,
                        {Text = terms.body}
                    ),
                }
            ),
            Actions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            text = terms.buttonText,
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.onClose,
                        },
                    },
                }
            ),
        }
    )
end