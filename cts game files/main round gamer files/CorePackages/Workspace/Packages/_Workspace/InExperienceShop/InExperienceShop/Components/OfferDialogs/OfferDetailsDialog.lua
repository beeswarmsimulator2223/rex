-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.OfferDialogs.OfferDetailsDialog
-- Decompile time: 2.89 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useRemainingTimeText = require(Parent.InExperienceOffers).Hooks.useRemainingTimeText
local useOfferModalText = require(InExperienceShop.Hooks.useOfferModalText)
local Dialog = Foundation.Dialog
local View = Foundation.View
local Text = Foundation.Text
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant

return function(a1)
    -- Line: 33
    -- upvalues: useRemainingTimeText (val), useOfferModalText (val), React (val), Dialog (val), DialogSize (val)
    -- upvalues: View (val), Text (val), ButtonVariant (val)
    -- types: a1: table
    local modal = a1.modal
    local v1 = modal.termsAndConditions ~= nil
    local v2 = useOfferModalText(modal.body, (useRemainingTimeText(a1.expirationTimeInUTC)))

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
                {LayoutOrder = 1, text = modal.title}
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    Body = React.createElement(
                        View,
                        {tag = "col gap-small size-full-0 auto-y"},
                        {
                            BodyText = React.createElement(
                                Dialog.Text,
                                {LayoutOrder = 1, Text = v2.bodyText}
                            ),
                            ViewTermsLink = if not v1 then
                                nil
                            else
                                React.createElement(
                                    Text,
                                    {
                                        tag = "auto-xy text-body-medium text-wrap text-align-x-left content-muted",
                                        RichText = true,
                                        LayoutOrder = 2,
                                        testId = "OfferViewTermsLink",
                                        Text = ("<u>%*</u>"):format(v2.viewTermsText),
                                        onActivated = a1.onViewTerms,
                                    }
                                ),
                        }
                    ),
                }
            ),
            Actions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            text = modal.buttonText,
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.onShopNow,
                        },
                    },
                }
            ),
        }
    )
end