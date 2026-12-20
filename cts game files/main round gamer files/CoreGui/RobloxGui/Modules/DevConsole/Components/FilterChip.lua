-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.FilterChip
-- Decompile time: 1.11 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Constants)
local u15 = {}
u15.on = {
    background = Color3.fromRGB(14, 26, 14),
    border = Color3.fromRGB(32, 64, 32),
    text = Color3.fromRGB(130, 220, 130),
}
u15.off = {
    background = Color3.fromRGB(18, 18, 18),
    border = Color3.fromRGB(40, 40, 40),
    text = Color3.fromRGB(150, 150, 150),
}
local u51 = UDim.new(0, 9)
local u55 = UDim.new(0, 8)

return function(a1)
    -- Line: 25
    -- upvalues: u15 (val), Roact (val), Constants (val), u51 (val), u55 (val)
    -- types: a1: table
    local on = a1.isOn and u15.on or u15.off
    local createElement = Roact.createElement
    local v1 = {
        Text = a1.name,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.new(0, 0, 0, 18),
        LayoutOrder = a1.layoutOrder,
        Font = Constants.Font.MainWindow,
        TextSize = Constants.DefaultFontSize.MainWindow + -3,
        TextColor3 = on.text,
        BackgroundColor3 = on.background,
        AutoButtonColor = false,
    }
    v1[Roact.Event.Activated] = a1.onActivated

    return createElement(
        "TextButton",
        v1,
        {
            Corner = Roact.createElement(
                "UICorner",
                {CornerRadius = u51}
            ),
            Stroke = Roact.createElement(
                "UIStroke",
                {Thickness = 1, Color = on.border}
            ),
            Padding = Roact.createElement(
                "UIPadding",
                {PaddingLeft = u55, PaddingRight = u55}
            ),
        }
    )
end