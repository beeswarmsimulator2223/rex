-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Components.Item
-- Decompile time: 4.26 ms

local Parent = script:FindFirstAncestor("BulkPurchaseApp").Parent
local React = require(Parent.React)
local StyledTextLabel = require(Parent.UIBlox).App.Text.StyledTextLabel
local useDesignTokens = require(Parent.Style).useDesignTokens
local FFlagReplaceMissingDesignTokens = (require(Parent.SharedFlags)).FFlagReplaceMissingDesignTokens
local Box = require(script.Parent.Box)

local function mapTokens(a1) -- Line: 14
    local Size_1200 = a1.Size.Size_1200
    local Size_200 = a1.Size.Size_200

    return {
        fontStyle = a1.Typography.BodyLarge,
        colorStyle = a1.Color.Content.Default,
        imageRightMargin = a1.Size.Size_300,
        imageBoxSize = Size_1200,
        imageBoxPadding = Size_200,
        imageBoxTransparency = a1.Color.Common.Shimmer.Transparency,
        imageBoxBackgroundColor = a1.Color.Common.Shimmer.Color3,
        imageBoxCornerRadius = a1.Radius.Medium,
        imageSize = Size_1200 - Size_200 * 2,
    }
end

return function(a1)
    -- Line: 38
    -- upvalues: useDesignTokens (val), mapTokens (val), React (val), Box (val), StyledTextLabel (val)
    -- upvalues: FFlagReplaceMissingDesignTokens (val)
    -- types: a1: table
    local v1 = useDesignTokens(mapTokens)
    local createElement = React.createElement
    local v2 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, v1.imageBoxSize),
        LayoutOrder = a1.LayoutOrder,
    }
    local v3 = {
        ImageBox = React.createElement(
            Box,
            {
                BorderSizePixel = 0,
                Size = UDim2.fromOffset(v1.imageBoxSize, v1.imageBoxSize),
                BackgroundTransparency = v1.imageBoxTransparency,
                BackgroundColor3 = v1.imageBoxBackgroundColor,
                padding = {
                    v1.imageBoxPadding,
                    v1.imageBoxPadding,
                    v1.imageBoxPadding,
                    v1.imageBoxPadding,
                },
                cornerRadius = UDim.new(0, v1.imageBoxCornerRadius),
            },
            {
                Image = React.createElement(
                    "ImageLabel",
                    {
                        Image = a1.image,
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(v1.imageSize, v1.imageSize),
                        [React.Tag] = "data-testid=BulkPurchaseApp_ItemImage",
                    }
                ),
            }
        ),
    }
    local createElement_4 = React.createElement
    local v4 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(v1.imageBoxSize + v1.imageRightMargin, 0),
        Size = UDim2.new(1, -(v1.imageBoxSize + v1.imageRightMargin), 1, 0),
    }
    local createElement_5 = React.createElement
    local v5 = {
        fontStyle = v1.fontStyle,
        colorStyle = v1.colorStyle,
        text = a1.name,
        textTruncate = Enum.TextTruncate.AtEnd,
        textYAlignment = Enum.TextYAlignment.Top,
        size = UDim2.new(0.66, 0, 1, 0),
    }
    local LineHeight = if not FFlagReplaceMissingDesignTokens then
        v1.fontStyle.lineHeight
    else
        v1.fontStyle.LineHeight
    v5.lineHeight = LineHeight
    v3.LineItem = createElement_4(
        "Frame",
        v4,
        createElement_5(StyledTextLabel, v5),
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(1, 0),
                Size = UDim2.new(0.33, 0, 1, 0),
                Position = UDim2.new(1, 0, 0, 0),
            },
            a1.endSlot
        )
    )

    return createElement("Frame", v2, v3)
end