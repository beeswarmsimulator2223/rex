-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.InfoBanner
-- Decompile time: 1.91 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local CellLabel = require(script.Parent.CellLabel)
local Constants = require(script.Parent.Parent.Constants)

return function(a1) -- Line: 18; upvalues: Roact (val), Constants (val), CellLabel (val); types: a1: table
    return Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 20),
            AutomaticSize = if not a1.autoHeight then nil else Enum.AutomaticSize.Y,
            LayoutOrder = a1.layoutOrder,
            BackgroundColor3 = Constants.Color.TextBoxGray,
        },
        {
            Accent = Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = UDim2.new(0, 2, 1, 0),
                    BackgroundColor3 = Constants.Color.HighlightBlue,
                }
            ),
            Label = Roact.createElement(
                CellLabel,
                {
                    text = a1.text,
                    size = UDim2.new(1, -10, if not a1.autoHeight then 1 else 0, 0),
                    automaticSize = if not a1.autoHeight then nil else Enum.AutomaticSize.Y,
                    pos = UDim2.new(0, 10, 0, 0),
                }
            ),
        }
    )
end