-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Components.ReportTextEntry
-- Decompile time: 2.47 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local normalizeFontFace = (require(CorePackages.Packages.Foundation)).Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle

return function(a1) -- Line: 13; upvalues: useStyle (val), React (val), normalizeFontFace (val); types: a1: table
    local v1 = useStyle()
    local FontSize_400 = v1.Tokens.FontSize.FontSize_400
    local Theme = v1.Theme
    local createElement = React.createElement
    local v2 = {
        Size = UDim2.new(1, 0, 0, 40 + v1.Tokens.Size.Size_600 + 20),
        BackgroundTransparency = v1.Theme.BackgroundDefault.Transparency,
        BackgroundColor3 = v1.Theme.BackgroundUIDefault.Color,
        AutomaticSize = Enum.AutomaticSize.Y,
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
        Size = UDim2.new(1, 0, 0, 40 + v1.Tokens.Size.Size_600),
        AutomaticSize = Enum.AutomaticSize.Y,
        Position = UDim2.new(0, 0, 0, 0),
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Theme.BackgroundUIDefault.Color,
        PlaceholderText = a1.placeholderText,
        FontFace = normalizeFontFace(v1.Tokens.Typography.BodyLarge.Font),
        Text = a1.text,
        TextSize = FontSize_400,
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
    }

    v4[React.Event.FocusLost] = function() -- Line: 55
    end

    v4[React.Event.Focused] = function() -- Line: 56
    end

    v4[React.Change.AbsoluteSize] = function() -- Line: 57
    end

    v4[React.Change.Text] = function(a1_2) -- Line: 58; upvalues: a1 (val)
        if a1.text ~= a1_2.Text then
            a1.onUpdate(a1_2.Text)
        end
    end

    v3.AbuseReportsText = createElement_4("TextBox", v4)

    return createElement("Frame", v2, v3)
end