-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting.InGameAssetReportUI.Components.ReportTextEntry
-- Decompile time: 3.20 ms

local Parent = script:FindFirstAncestor("InGameAssetReporting").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = (require(Parent.Foundation)).Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle

return function(a1) -- Line: 15; upvalues: useStyle (val), React (val), normalizeFontFace (val); types: a1: table
    local v1 = useStyle()
    local BaseSize = v1.Font.BaseSize
    local Theme = v1.Theme
    local createElement = React.createElement
    local v2 = {
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 60),
        BackgroundTransparency = v1.Theme.BackgroundDefault.Transparency,
        BackgroundColor3 = v1.Theme.BackgroundDefault.Color,
    }
    local v3 = {
        UIPadding = React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10),
                PaddingTop = UDim.new(0, 10),
                PaddingBottom = UDim.new(0, 10),
            }
        ),
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, 8)}
        ),
    }
    local createElement_4 = React.createElement
    local v4 = {
        Size = UDim2.new(1, 0, 0, 40),
        Position = UDim2.new(0, 0, 0, 0),
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Theme.BackgroundDefault.Color,
        PlaceholderText = a1.placeholderText,
        FontFace = normalizeFontFace(v1.Tokens.Typography.BodyLarge.Font),
        Text = a1.text,
        TextSize = BaseSize,
        TextColor3 = Theme.TextDefault.Color,
        TextTransparency = Theme.TextDefault.Transparency,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        BackgroundTransparency = Theme.BackgroundDefault.Transparency,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        RichText = false,
        MultiLine = true,
        TextWrapped = true,
        ClearTextOnFocus = false,
        OverlayNativeInput = true,
        ClipsDescendants = true,
    }

    v4[React.Change.Text] = function(a1_2) -- Line: 57; upvalues: a1 (val)
        if a1.text ~= a1_2.Text then
            a1.onUpdate(a1_2.Text)
        end
    end

    v3.ReportCommentTextBox = createElement_4("TextBox", v4)

    return createElement("Frame", v2, v3)
end