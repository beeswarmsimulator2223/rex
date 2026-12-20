-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.MessageLayoutContainer.SelectableUsername
-- Decompile time: 0.71 ms

local Parent = (script:FindFirstAncestor("ChatUIPrimitives")).Parent
local React = require(Parent.React)

return React.memo(function(a1) -- Line: 23; upvalues: React (val); types: a1: table
    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY},
        {
            layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 0),
                }
            ),
            username = React.createElement(
                "TextButton",
                {
                    BackgroundTransparency = 1,
                    RichText = true,
                    TextTransparency = 1,
                    TextStrokeTransparency = 1,
                    TextWrapped = false,
                    AutoButtonColor = false,
                    LayoutOrder = 1,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Text = a1.prefixText,
                    FontFace = a1.fontFace,
                    TextSize = a1.textSize,
                    SelectionImageObject = a1.selectionCursor,
                    ref = a1.buttonRef,
                }
            ),
        }
    )
end)