-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.FreezeToggle
-- Decompile time: 1.03 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Parent.Constants)
local u19 = UDim.new(0, 6)

return function(a1) -- Line: 17; upvalues: Roact (val), Constants (val), u19 (val); types: a1: table
    local createElement = Roact.createElement
    local v1 = {
        Text = if not a1.frozen then "Freeze" else "Frozen",
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.new(0, 0, 0, 16),
        LayoutOrder = a1.layoutOrder,
        Font = Constants.Font.MainWindow,
        TextSize = Constants.DefaultFontSize.MainWindow + -2,
    }
    local HighlightBlue = a1.frozen and Constants.Color.HighlightBlue
        or Constants.Color.Text
    v1.TextColor3 = HighlightBlue
    v1.BackgroundColor3 = Constants.Color.UnselectedGray
    v1.BorderSizePixel = 1
    v1.BorderColor3 = Constants.Color.Text
    v1[Roact.Event.Activated] = a1.onToggle

    return createElement(
        "TextButton",
        v1,
        {
            Padding = Roact.createElement(
                "UIPadding",
                {PaddingLeft = u19, PaddingRight = u19}
            ),
        }
    )
end