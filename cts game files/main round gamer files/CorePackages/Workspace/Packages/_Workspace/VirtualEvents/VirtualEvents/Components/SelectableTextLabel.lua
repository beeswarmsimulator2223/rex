-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.SelectableTextLabel
-- Decompile time: 4.44 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local Cryo = require(VirtualEvents.Parent.Cryo)
local React = require(VirtualEvents.Parent.React)
local useStyle = require(VirtualEvents.Parent.UIBlox).Core.Style.useStyle

return function(a1) -- Line: 15; upvalues: useStyle (val), Cryo (val), React (val); types: a1: table
    local BaseSize = useStyle().Font.BaseSize
    return React.createElement(
        "TextBox",
        Cryo.Dictionary.join(
            {
                BackgroundTransparency = 1,
                ClearTextOnFocus = false,
                TextEditable = false,
                ClipsDescendants = true,
                AutomaticSize = Enum.AutomaticSize.XY,
                Font = a1.fontStyle.Font,
                TextColor3 = a1.colorStyle.Color,
                TextTransparency = a1.colorStyle.Transparency,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
            },
            a1,
            {fontStyle = Cryo.None, colorStyle = Cryo.None}
        ),
        {
            TextSizeConstraint = React.createElement(
                "UITextSizeConstraint",
                {
                    MaxTextSize = a1.fontStyle.RelativeSize * BaseSize,
                    MinTextSize = a1.fontStyle.RelativeMinSize * BaseSize,
                }
            ),
        }
    )
end