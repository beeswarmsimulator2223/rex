-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Components.PriceBoxLine_DEPRECATED
-- Decompile time: 2.49 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local React = require(Parent.React)
local useDesignTokens = require(Parent.Style).useDesignTokens
local StyledTextLabel = require(Parent.UIBlox).App.Text.StyledTextLabel
local LineItemLayout = require(script.Parent.LineItemLayout)
local Price_DEPRECATED = require(script.Parent.Price_DEPRECATED)
local PriceBoxLineVariantEnum = require(BulkPurchaseApp.Enums.PriceBoxLineVariantEnum)

return function(a1)
    -- Line: 21
    -- upvalues: useDesignTokens (val), PriceBoxLineVariantEnum (val), React (val), LineItemLayout (val)
    -- upvalues: StyledTextLabel (val), Price_DEPRECATED (val)
    -- types: a1: table
    local v1 = useDesignTokens()
    local BodyLarge = if a1.variant ~= PriceBoxLineVariantEnum.Danger then
        v1.Typography.BodyLarge
    else
        {
            LineHeight = v1.Typography.BodyLarge.LineHeight,
            Font = v1.Typography.TitleLarge.Font,
            FontSize = v1.Typography.BodyLarge.FontSize,
            LetterSpacing = v1.Typography.BodyLarge.LetterSpacing,
        }
    local Default = v1.Color.Content.Default

    if a1.variant == PriceBoxLineVariantEnum.Highlight then
        Default = v1.Color.Content.Emphasis
    elseif a1.variant == PriceBoxLineVariantEnum.Danger then
        Default = v1.Color.System.Alert
    end

    return React.createElement(
        LineItemLayout,
        {
            LayoutOrder = a1.LayoutOrder,
            startSlot = React.createElement(
                StyledTextLabel,
                {fontStyle = BodyLarge, colorStyle = Default, text = a1.text}
            ),
            endSlot = React.createElement(
                Price_DEPRECATED,
                {colorStyle = Default, fontStyle = BodyLarge, amount = a1.amount}
            ),
        }
    )
end