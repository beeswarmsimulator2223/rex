-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Components.PriceBoxLine
-- Decompile time: 2.76 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local PriceBoxLineLayout = require(script.Parent.PriceBoxLineLayout)
local Price = require(script.Parent.Price)
local PriceBoxLineVariantEnum = require(BulkPurchaseApp.Enums.PriceBoxLineVariantEnum)

return function(a1)
    -- Line: 22
    -- upvalues: useTokens (val), PriceBoxLineVariantEnum (val), React (val), PriceBoxLineLayout (val), Text (val)
    -- upvalues: View (val), Price (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = {
        LineHeight = v1.Typography.BodyLarge.LineHeight,
        FontSize = v1.Typography.BodyLarge.FontSize,
    }
    local Font = if a1.variant ~= PriceBoxLineVariantEnum.Danger then
        v1.Typography.BodyLarge.Font
    else
        v1.Typography.TitleLarge.Font
    v2.Font = Font
    local Default = v1.Color.Content.Default

    if a1.variant == PriceBoxLineVariantEnum.Highlight then
        Default = v1.Color.Content.Emphasis
    elseif a1.variant == PriceBoxLineVariantEnum.Danger then
        Default = v1.Color.System.Alert
    end

    local createElement = React.createElement
    local v3 = {
        LayoutOrder = a1.LayoutOrder,
        startSlot = React.createElement(
            Text,
            {tag = "auto-xy", fontStyle = v2, textStyle = Default, Text = a1.text}
        ),
    }
    local v4 = if not a1.originalPrice then
        React.createElement(
            Price,
            {textStyle = Default, fontStyle = v2, amount = a1.amount}
        )
    else
        React.createElement(
            View,
            {tag = "row align-y-center gap-small auto-xy"},
            {
                OriginalPrice = React.createElement(
                    Price,
                    {
                        strikethrough = true,
                        LayoutOrder = 1,
                        textStyle = Default,
                        fontStyle = v2,
                        amount = a1.originalPrice,
                    }
                ),
                CurrentPrice = React.createElement(
                    Price,
                    {
                        LayoutOrder = 2,
                        textStyle = Default,
                        fontStyle = v2,
                        amount = a1.amount,
                    }
                ),
            }
        )
    v3.endSlot = v4

    return createElement(PriceBoxLineLayout, v3)
end