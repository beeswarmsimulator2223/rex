-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.LineGraphHoverDisplay
-- Decompile time: 3.56 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Constants)
local HoverGreen = Constants.Color.HoverGreen
local LineWidth = Constants.GeneralFormatting.LineWidth
local TextPadding = Constants.Graph.TextPadding
local InnerPaddingY = Constants.Graph.InnerPaddingY

return function(a1)
    -- Line: 10
    -- upvalues: Roact (val), LineWidth (val), HoverGreen (val), TextPadding (val), InnerPaddingY (val)
    local hoverLineX = a1.hoverLineX
    local hoverLineY = a1.hoverLineY
    local hoverValX = a1.hoverValX
    local hoverValY = a1.hoverValY
    local stringFormatX = a1.stringFormatX
    local stringFormatY = a1.stringFormatY
    local createElement = Roact.createElement
    local v1 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
    local v2 = {
        hoverLine = Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = UDim2.new(0, LineWidth, 1, 0),
                Position = UDim2.new(0, hoverLineX, 0, 0),
                BackgroundColor3 = HoverGreen,
            }
        ),
    }
    v2.HoverHorizontal = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(0, hoverLineX + TextPadding, 0, LineWidth),
            Position = UDim2.new(0, -TextPadding, 1 - InnerPaddingY, -hoverLineY),
            BackgroundColor3 = HoverGreen,
        }
    )
    local createElement_4 = Roact.createElement
    local v3 = {
        BackgroundTransparency = 1,
        Text = stringFormatY and stringFormatY(hoverValY) or hoverValY,
        TextColor3 = HoverGreen,
        TextXAlignment = Enum.TextXAlignment.Right,
    }
    v3.Position = UDim2.new(0, -TextPadding - 2, 1 - InnerPaddingY, -hoverLineY)
    v2.HoverTextY = createElement_4("TextLabel", v3)
    v2.HoverTextX = Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            Text = stringFormatX and stringFormatX(hoverValX) or hoverValX,
            TextColor3 = HoverGreen,
            TextXAlignment = Enum.TextXAlignment.Center,
            Position = UDim2.new(0, hoverLineX, 1, TextPadding),
        }
    )

    return createElement("Frame", v1, v2)
end