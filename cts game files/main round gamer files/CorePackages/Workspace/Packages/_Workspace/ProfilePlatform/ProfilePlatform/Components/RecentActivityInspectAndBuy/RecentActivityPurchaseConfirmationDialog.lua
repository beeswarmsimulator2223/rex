-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.RecentActivityInspectAndBuy.RecentActivityPurchaseConfirmationDialog
-- Decompile time: 8.26 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local LocalizationService = game:GetService("LocalizationService")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local NumberLocalization = (require(Parent.Localization)).NumberLocalization
local View = Foundation.View
local Text = Foundation.Text
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local Orientation = Foundation.Enums.Orientation
local IconName = Foundation.Enums.IconName
local getIconRichText = Foundation.Utility.getIconRichText

return function(a1)
    -- Line: 28
    -- upvalues: useLocalization (val), React (val), NumberLocalization (val), LocalizationService (val)
    -- upvalues: getIconRichText (val), IconName (val), Dialog (val), DialogSize (val), View (val), Text (val)
    -- upvalues: Orientation (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = useLocalization({
        buyTitle = "IAPExperience.PurchasePrompt.Header.BuyAvatar",
        buyAction = "IAPExperience.PurchasePrompt.Action.Buy",
        totalPrice = "IAPExperience.PurchasePrompt.Label.TotalPriceV2",
    })
    return React.createElement(
        Dialog.Root,
        {
            hasBackdrop = true,
            disablePortal = false,
            size = DialogSize.Small,
            onClose = React.useCallback(
                function() -- Line: 40; upvalues: a1 (val)
                    if a1.isPurchasing then
                        return
                    end

                    a1.onCancel()
                end,
                {a1.isPurchasing, a1.onCancel}
            ),
        },
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = v1.buyTitle}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    PriceTotal = React.createElement(
                        View,
                        {
                            tag = "size-full-1300 padding-bottom-large padding-left-xxsmall padding-right-xxsmall padding-top-small",
                        },
                        {
                            BorderContainer = React.createElement(
                                View,
                                {
                                    tag = "row align-x-center align-y-center auto-xy padding-x-large padding-y-xsmall stroke-default radius-medium",
                                },
                                {
                                    LeftSide = React.createElement(
                                        View,
                                        {
                                            LayoutOrder = 1,
                                            tag = "row align-y-center gap-small padding-y-xsmall",
                                            Size = UDim2.new(0.5, 0, 1, 0),
                                        },
                                        {
                                            Label = React.createElement(
                                                Text,
                                                {LayoutOrder = 1, tag = "auto-xy padding-y-xsmall text-title-medium text-align-x-left content-default", Text = v1.totalPrice}
                                            ),
                                        }
                                    ),
                                    RightSide = React.createElement(
                                        View,
                                        {
                                            LayoutOrder = 2,
                                            tag = "row align-x-right align-y-center gap-large padding-y-xsmall",
                                            Size = UDim2.new(0.5, 0, 1, 0),
                                        },
                                        {
                                            Price = React.createElement(
                                                Text,
                                                {LayoutOrder = 1, tag = "auto-xy padding-y-xsmall text-title-medium text-align-x-right content-emphasis", RichText = true, Text = React.useMemo(
                                                    function()
                                                        -- Line: 35
                                                        -- upvalues: NumberLocalization (upval), a1 (val)
                                                        -- upvalues: LocalizationService (upval)
                                                        -- upvalues: getIconRichText (upval), IconName (upval)
                                                        local v1 = NumberLocalization.localize(a1.totalPrice, LocalizationService.RobloxLocaleId)
                                                        return (("%* %*"):format(getIconRichText(IconName.Robux), v1))
                                                    end,
                                                    {a1.totalPrice, LocalizationService.RobloxLocaleId}
                                                )}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    orientation = Orientation.Horizontal,
                    actions = {
                        {
                            text = v1.buyAction,
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.onConfirm,
                        },
                    },
                }
            ),
        }
    )
end