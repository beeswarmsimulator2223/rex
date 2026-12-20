-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiTooltip
-- Decompile time: 1.86 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Tooltip = Foundation.Tooltip
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local u17 = {
    Top = PopoverSide.Top,
    Bottom = PopoverSide.Bottom,
    Left = PopoverSide.Left,
    Right = PopoverSide.Right,
}
local u22 = {Start = PopoverAlign.Start, Center = PopoverAlign.Center, End = PopoverAlign.End}

return React.memo(function(a1)
    -- Line: 40
    -- upvalues: React (val), Tooltip (val), u17 (val), u22 (val)
    -- types: a1: table
    if a1.anchor == nil then
        return nil
    end

    return React.createElement(
        Tooltip,
        {
            title = a1.title or "",
            text = a1.text,
            shortcut = if not a1.shortcut then
                nil
            else
                if not (#a1.shortcut > 0) then nil else a1.shortcut,
            side = u17[a1.side or ""],
            align = u22[a1.align or ""],
            LayoutOrder = a1.layoutOrder,
        },
        a1.anchor
    )
end)