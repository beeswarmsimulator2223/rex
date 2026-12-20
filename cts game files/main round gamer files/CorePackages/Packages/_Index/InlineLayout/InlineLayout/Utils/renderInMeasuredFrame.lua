-- Script path: game:GetService("CorePackages").Packages._Index.InlineLayout.InlineLayout.Utils.renderInMeasuredFrame
-- Decompile time: 0.77 ms

local Parent = script:FindFirstAncestor("Utils").Parent.Parent
local React = require(Parent.React)
local Flags = (require(Parent.MarkdownCore)).Flags

return function(a1, a2, a3) -- Line: 9; upvalues: React (val), Flags (val); types: a2: number, a3: number
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            key = tostring(a3),
            LayoutOrder = a3,
            Size = UDim2.fromOffset(a2, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        if Flags.FFlagMarkdownTables then
            a1
        else
            if not Flags.FFlagMarkdownTagFallbacks then {Element = a1} else a1
    )
end