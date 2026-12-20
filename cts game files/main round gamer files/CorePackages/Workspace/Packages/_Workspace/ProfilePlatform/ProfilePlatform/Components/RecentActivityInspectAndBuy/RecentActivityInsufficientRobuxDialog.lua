-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.RecentActivityInspectAndBuy.RecentActivityInsufficientRobuxDialog
-- Decompile time: 8.49 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local LocalizationService = game:GetService("LocalizationService")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local NumberLocalization = require(Parent.Localization).NumberLocalization
local useOpenRobuxUpsell = require(ProfilePlatform.Components.InspectAvatar.useOpenRobuxUpsell)
local View = Foundation.View
local Text = Foundation.Text
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local Orientation = Foundation.Enums.Orientation
local IconName = Foundation.Enums.IconName
local getIconRichText = Foundation.Utility.getIconRichText

local function AmountLine(a1)
    -- Line: 23
    -- upvalues: NumberLocalization (val), LocalizationService (val), React (val), View (val), Text (val)
    -- upvalues: getIconRichText (val), IconName (val)
    -- types: a1: table
    local v1 = NumberLocalization.localize(a1.amount, LocalizationService.RobloxLocaleId)
    local v2 = if not a1.isAlert then
        "text-body-medium content-default"
    else
        "text-title-medium content-alert"

    return React.createElement(
        View,
        {tag = "row align-y-center gap-large size-full-0 auto-y", LayoutOrder = a1.layoutOrder},
        {
            Label = React.createElement(
                View,
                {LayoutOrder = 1, tag = "fill auto-y"},
                {
                    Text = React.createElement(
                        Text,
                        {Text = a1.label, tag = ("auto-xy text-align-x-left %*"):format(v2)}
                    ),
                }
            ),
            Amount = React.createElement(
                View,
                {LayoutOrder = 2, tag = "auto-xy"},
                {
                    Text = React.createElement(
                        Text,
                        {
                            RichText = true,
                            Text = ("%* %*"):format(getIconRichText(IconName.Robux), v1),
                            tag = ("auto-xy text-align-x-right %*"):format(v2),
                        }
                    ),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 64
    -- upvalues: useLocalization (val), useOpenRobuxUpsell (val), React (val), Dialog (val), DialogSize (val)
    -- upvalues: View (val), AmountLine (val), Orientation (val), ButtonVariant (val)
    -- types: a1: table
    local totalPrice = a1.totalPrice
    local robuxBalance = a1.robuxBalance
    local v1 = math.max(totalPrice - robuxBalance, 0)
    local v2 = useLocalization({
        title = "IAPExperience.InsufficientRobux.Title.InsufficientRobux",
        currentBalance = "IAPExperience.InsufficientRobux.Text.CurrentBalance",
        missingRobux = "IAPExperience.InsufficientRobux.Text.MissingRobux",
        orderTotal = "IAPExperience.PurchasePrompt.Label.TotalPriceV2",
        buyRobux = "IAPExperience.InsufficientRobux.Action.BuyRobux",
    })

    return React.createElement(
        Dialog.Root,
        {
            hasBackdrop = true,
            disablePortal = false,
            size = DialogSize.Small,
            onClose = a1.onClose,
        },
        {
            Title = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = v2.title}
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    PriceBoxPadding = React.createElement(
                        View,
                        {tag = "size-full-0 auto-y padding-xxsmall"},
                        {
                            PriceBox = React.createElement(
                                View,
                                {
                                    tag = "col gap-large size-full-0 auto-y padding-medium stroke-standard stroke-default radius-medium",
                                },
                                {
                                    BalanceLines = React.createElement(
                                        View,
                                        {LayoutOrder = 1, tag = "col gap-xsmall size-full-0 auto-y"},
                                        {
                                            CurrentBalance = React.createElement(
                                                AmountLine,
                                                {layoutOrder = 1, label = v2.currentBalance, amount = robuxBalance}
                                            ),
                                            MissingRobux = React.createElement(
                                                AmountLine,
                                                {layoutOrder = 2, isAlert = true, label = v2.missingRobux, amount = v1}
                                            ),
                                        }
                                    ),
                                    OrderTotal = React.createElement(
                                        AmountLine,
                                        {
                                            layoutOrder = 2,
                                            label = v2.orderTotal,
                                            amount = totalPrice,
                                        }
                                    ),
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
                    orientation = Orientation.Horizontal,
                    actions = {
                        {
                            text = v2.buyRobux,
                            variant = ButtonVariant.Emphasis,
                            onActivated = useOpenRobuxUpsell(totalPrice, a1.onClose),
                        },
                    },
                }
            ),
        }
    )
end