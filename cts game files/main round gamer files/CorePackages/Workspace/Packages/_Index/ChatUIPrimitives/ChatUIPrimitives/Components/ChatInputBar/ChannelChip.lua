-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ChatInputBar.ChannelChip
-- Decompile time: 0.81 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

return function(a1) -- Line: 14; upvalues: React (val), Foundation (val); types: a1: table
    local v1 = (a1.sideChipText or "") ~= "" and a1.showSideChip ~= false
    local createElement = React.createElement
    local Text = Foundation.Text
    local v2 = {
        tag = "text-caption-medium text-wrap content-emphasis",
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.fromScale(0, 1),
        Text = a1.sideChipText or "",
        TextTransparency = a1.transparency or 1,
        Visible = v1,
    }
    v2[React.Change.AbsoluteSize] = a1.onAbsoluteSizeChanged
    v2.onActivated = a1.onSideChipActivated

    return createElement(Text, v2)
end