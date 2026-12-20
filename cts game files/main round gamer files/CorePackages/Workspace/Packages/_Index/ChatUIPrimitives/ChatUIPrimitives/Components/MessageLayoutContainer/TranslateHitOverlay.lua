-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.MessageLayoutContainer.TranslateHitOverlay
-- Decompile time: 1.10 ms

local Parent = (script:FindFirstAncestor("ChatUIPrimitives")).Parent
local React = require(Parent.React)

return React.memo(function(a1) -- Line: 32; upvalues: React (val); types: a1: table
    local createElement = React.createElement
    local v1 = {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY}
    local v2 = {
        layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 0),
            }
        ),
        prefixSpacer = React.createElement(
            "TextButton",
            {
                BackgroundTransparency = 1,
                RichText = true,
                TextTransparency = 1,
                TextStrokeTransparency = 1,
                TextWrapped = false,
                Active = false,
                AutoButtonColor = false,
                Selectable = false,
                LayoutOrder = 1,
                AutomaticSize = Enum.AutomaticSize.XY,
                Text = a1.prefixText .. " ",
                FontFace = a1.fontFace,
                TextSize = a1.textSize,
            }
        ),
    }
    local createElement_4 = React.createElement
    local v3 = {
        BackgroundTransparency = 1,
        Image = "rbxasset://textures/translateIcon.png",
        HoverImage = "rbxasset://textures/translateIconDark.png",
        PressedImage = "rbxasset://textures/translateIconDark.png",
        Size = UDim2.fromOffset(a1.textSize - 2, a1.textSize - 2),
        AutoButtonColor = false,
        Selectable = false,
        LayoutOrder = 2,
    }
    v3[React.Event.Activated] = a1.onActivated
    v2.icon = createElement_4("ImageButton", v3)

    return createElement("Frame", v1, v2)
end)