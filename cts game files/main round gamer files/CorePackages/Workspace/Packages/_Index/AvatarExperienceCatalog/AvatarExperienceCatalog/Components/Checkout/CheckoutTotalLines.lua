-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Checkout.CheckoutTotalLines
-- Decompile time: 2.72 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SharedFlags = require(Parent.SharedFlags)
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local getIconRichText = Foundation.Utility.getIconRichText
local FFlagAXMISWithBlackbird = SharedFlags.FFlagAXMISWithBlackbird

return function(a1)
    -- Line: 21
    -- upvalues: useLocalization (val), React (val), Foundation (val), FFlagAXMISWithBlackbird (val)
    -- upvalues: getIconRichText (val)
    -- types: a1: table
    local v1 = useLocalization({totalItemsLabel = {"Feature.Catalog.Label.TotalItemsParenthesis", itemCount = a1.itemCount}})
    local createElement = React.createElement
    local View = Foundation.View
    local v2 = {
        tag = "size-full-0 auto-y col gap-small",
        LayoutOrder = if not FFlagAXMISWithBlackbird then nil else a1.LayoutOrder,
    }
    local v3 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v4 = {
        ItemCount = React.createElement(
            Foundation.Text,
            {
                tag = "auto-xy text-title-medium content-emphasis",
                LayoutOrder = 1,
                Text = v1.totalItemsLabel,
            }
        ),
    }
    v4.TotalPrice = React.createElement(
        Foundation.View,
        {tag = "auto-xy row items-center gap-small", LayoutOrder = 2},
        {
            OriginalPrice = if not a1.totalPrice
                or not a1.totalOriginalPrice or not (a1.totalPrice < a1.totalOriginalPrice) then
                nil
            else
                React.createElement(
                    Foundation.Text,
                    {
                        tag = "auto-xy text-title-small content-muted",
                        LayoutOrder = 1,
                        RichText = true,
                        Text = "<s>"
                            .. (("%* %*"):format(getIconRichText(Foundation.Enums.IconName.Robux), a1.totalOriginalPrice))
                                .. "</s>",
                    }
                ),
            TotalPriceText = React.createElement(
                Foundation.Text,
                {
                    tag = "auto-xy text-title-medium content-emphasis",
                    LayoutOrder = 2,
                    RichText = true,
                    Text = ("%* %*"):format(getIconRichText(Foundation.Enums.IconName.Robux), a1.totalPrice),
                }
            ),
        }
    )
    v3.TotalLine = createElement_2(
        View_2,
        {tag = "size-full-0 auto-y fill flex-between items-center row gap-small"},
        v4
    )

    return createElement(View, v2, v3)
end