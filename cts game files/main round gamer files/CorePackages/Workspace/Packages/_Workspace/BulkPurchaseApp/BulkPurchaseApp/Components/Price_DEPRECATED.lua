-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Components.Price_DEPRECATED
-- Decompile time: 3.27 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("BulkPurchaseApp").Parent
local React = require(Parent.React)
local useDesignTokens = require(Parent.Style).useDesignTokens
local NumberLocalization = require(Parent.Localization).NumberLocalization
local UIBlox = require(Parent.UIBlox)
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images

local function PriceIcon(a1) -- Line: 19; upvalues: React (val), ImageSetLabel (val), Images (val); types: a1: table
    return React.createElement(
        ImageSetLabel,
        {
            ImageTransparency = 0,
            BackgroundTransparency = 1,
            Size = a1.Size,
            Image = Images["icons/common/robux_small"],
            ImageColor3 = a1.color,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end

return function(a1)
    -- Line: 36
    -- upvalues: useDesignTokens (val), React (val), PriceIcon (val), StyledTextLabel (val), NumberLocalization (val)
    -- upvalues: LocalizationService (val)
    -- types: a1: table
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, (useDesignTokens()).Size.Size_100),
            }
        ),
        React.createElement(
            PriceIcon,
            {
                LayoutOrder = 1,
                Size = UDim2.fromOffset(a1.fontStyle.FontSize, a1.fontStyle.FontSize),
                color = a1.colorStyle.Color3,
            }
        ),
        React.createElement(
            StyledTextLabel,
            {
                layoutOrder = 2,
                fontStyle = a1.fontStyle,
                colorStyle = a1.colorStyle,
                text = NumberLocalization.localize(a1.amount, LocalizationService.RobloxLocaleId),
                textXAlignment = Enum.TextXAlignment.Right,
            }
        )
    )
end