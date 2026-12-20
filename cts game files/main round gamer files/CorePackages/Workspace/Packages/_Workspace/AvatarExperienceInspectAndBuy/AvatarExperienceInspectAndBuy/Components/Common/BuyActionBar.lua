-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.Common.BuyActionBar
-- Decompile time: 8.31 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local shouldShowPriceLabel = (require(AvatarExperienceInspectAndBuy.Utils.itemDetailsUtils)).shouldShowPriceLabel
local ButtonVariant = Foundation.Enums.ButtonVariant

require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)

local FFlagAXIaBPlusExclusiveUpsell = (require(Parent.AvatarExperienceFlags)).FFlagAXIaBPlusExclusiveUpsell

return function(a1)
    -- Line: 59
    -- upvalues: useTokens (val), React (val), shouldShowPriceLabel (val), Foundation (val)
    -- upvalues: FFlagAXIaBPlusExclusiveUpsell (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local useMemo = React.useMemo
    local v3 = {a1.priceStatus}
    local v4 = useMemo(
        function() -- Line: 62; upvalues: shouldShowPriceLabel (upval), a1 (val)
            return shouldShowPriceLabel(a1.priceStatus)
        end,
        v3
    )
    local createElement = React.createElement
    local View = Foundation.View
    local v5 = {}

    if not a1.priceLabel then
        v1 = nil
    else
        v1 = React.createElement(
            Foundation.View,
            {
                tag = "size-full-800 row flex-x-between align-y-center gap-small",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
            },
            {
                PriceDescriptionLabel = React.createElement(
                    Foundation.Text,
                    {
                        tag = "auto-xy text-title-medium content-emphasis text-truncate-end",
                        LayoutOrder = 1,
                        Text = if not v4 then "" else a1.priceLabel.leftLabel,
                    }
                ),
                RobuxLabel = if not v4 then
                    nil
                else
                    React.createElement(
                        Foundation.View,
                        {tag = "auto-xy row align-x-left align-y-center gap-xsmall", LayoutOrder = 2},
                        {
                            PriceText = React.createElement(
                                Foundation.Text,
                                {
                                    tag = "auto-xy text-body-large content-emphasis text-truncate-end",
                                    LayoutOrder = 2,
                                    Text = a1.priceLabel.priceInRobux,
                                }
                            ),
                            Robux = React.createElement(
                                Foundation.Icon,
                                {
                                    name = "robux",
                                    LayoutOrder = 1,
                                    style = v2.Color.ActionStandard.Foreground,
                                    size = Foundation.Enums.IconSize.Small,
                                }
                            ),
                        }
                    ),
            }
        )
    end

    v5.InfoFrame = v1
    v5.PurchaseButton = React.createElement(
        Foundation.Button,
        {
            LayoutOrder = 2,
            size = Foundation.Enums.InputSize.Medium,
            fillBehavior = Foundation.Enums.FillBehavior.Fill,
            width = UDim.new(1, 0),
            text = a1.purchaseButtonProps.purchaseButtonText,
            variant = a1.purchaseButtonProps.variant,
            isDisabled = a1.purchaseButtonProps.isDisabled,
            onActivated = a1.purchaseButtonProps.onPurchase,
            testId = if not FFlagAXIaBPlusExclusiveUpsell then nil else a1.purchaseButtonProps.testId,
        }
    )

    return createElement(
        View,
        {
            tag = "size-full col gap-xsmall align-x-center padding-x-large padding-bottom-medium",
            LayoutOrder = 1,
        },
        v5
    )
end