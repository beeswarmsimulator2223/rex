-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Components.ItemListHeader
-- Decompile time: 1.35 ms

local Parent = script:FindFirstAncestor("BulkPurchaseApp").Parent
local React = require(Parent.React)
local useDesignTokens = require(Parent.Style).useDesignTokens
local StyledTextLabel = require(Parent.UIBlox).App.Text.StyledTextLabel
local LineItemLayout = require(script.Parent.LineItemLayout)

return function(a1)
    -- Line: 17
    -- upvalues: useDesignTokens (val), React (val), LineItemLayout (val), StyledTextLabel (val)
    -- types: a1: table
    local v1 = useDesignTokens()
    local v2 = {
        LineHeight = v1.Typography.BodyLarge.LineHeight,
        Font = v1.Typography.TitleLarge.Font,
        FontSize = v1.Typography.BodyLarge.FontSize,
        LetterSpacing = v1.Typography.BodyLarge.LetterSpacing,
    }
    local Emphasis = v1.Color.Content.Emphasis

    return React.createElement(
        LineItemLayout,
        {
            startSlot = React.createElement(
                StyledTextLabel,
                {fontStyle = v2, colorStyle = Emphasis, text = a1.heading}
            ),
            endSlot = React.createElement(
                StyledTextLabel,
                {fontStyle = v2, colorStyle = Emphasis, text = a1.itemCount}
            ),
            LayoutOrder = a1.LayoutOrder,
        }
    )
end