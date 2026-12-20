-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.AXTooltip.AXTooltip
-- Decompile time: 3.33 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Popover = Foundation.Popover
local PopoverAlign = Foundation.Enums.PopoverAlign
local Radius = Foundation.Enums.Radius
local FFlagAXTooltipAlignAndMaxWidth = require(Parent.AvatarExperienceFlags).FFlagAXTooltipAlignAndMaxWidth
local u23 = {}
u23.Top = UDim2.fromScale(0.5, 0)
u23.Bottom = UDim2.fromScale(0.5, 1)
u23.Left = UDim2.fromScale(0, 0.5)
u23.Right = UDim2.fromScale(1, 0.5)
local u40 = {}
u40.Top = {Position = UDim2.fromScale(0, 0), Size = UDim2.fromScale(1, 0)}
u40.Bottom = {Position = UDim2.fromScale(0, 1), Size = UDim2.fromScale(1, 0)}
u40.Left = {Position = UDim2.fromScale(0, 0), Size = UDim2.fromScale(0, 1)}
u40.Right = {Position = UDim2.fromScale(1, 0), Size = UDim2.fromScale(0, 1)}

return function(a1)
    -- Line: 42
    -- upvalues: useTokens (val), FFlagAXTooltipAlignAndMaxWidth (val), React (val), Popover (val), u40 (val), u23 (val)
    -- upvalues: PopoverAlign (val), Radius (val), Foundation (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = if not FFlagAXTooltipAlignAndMaxWidth then nil else React.useRef(nil)
    local createElement = React.createElement
    local Root = Popover.Root
    local v3 = {isOpen = a1.isOpen}
    local v4 = {
        AXTooltipAnchorEdge = if not FFlagAXTooltipAlignAndMaxWidth or not a1.align then
            nil
        else
            React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Position = u40[a1.popoverSide].Position,
                    Size = u40[a1.popoverSide].Size,
                    ref = v2,
                }
            ),
        AXTooltipAnchor = React.createElement(
            Popover.Anchor,
            {
                anchorRef = if not FFlagAXTooltipAlignAndMaxWidth then nil else if not a1.align then nil else v2,
                Position = u23[a1.popoverSide],
            }
        ),
    }
    local createElement_4 = React.createElement
    local Content = Popover.Content
    local v5 = {}
    local align = if not FFlagAXTooltipAlignAndMaxWidth then
        PopoverAlign.Center
    else
        if not a1.align then PopoverAlign.Center else a1.align
    v5.align = align
    v5.side = a1.popoverSide
    v5.backgroundStyle = v1.Color.System.Contrast
    v5.radius = Radius.Medium
    local v6 = {
        AXTooltipTextFrame = React.createElement(
            Foundation.View,
            {tag = "col gap-xsmall padding-y-small padding-x-medium auto-xy"},
            {
                AXTooltipTitle = React.createElement(
                    Foundation.Text,
                    {
                        Text = a1.tooltipText,
                        Size = if not a1.maxWidth then nil else UDim2.new(0, a1.maxWidth, 0, 0),
                        tag = if not a1.maxWidth then
                            "auto-xy text-title-medium content-inverse-emphasis"
                        else
                            "auto-y text-title-medium content-inverse-emphasis",
                        TextWrapped = if not a1.maxWidth then nil else true,
                    }
                ),
            }
        ),
    }
    local createElement_7 = React.createElement
    local v7 = {Transparency = 1}
    v7[React.Event.Activated] = a1.onTooltipActivated
    v7.Size = UDim2.fromScale(1, 1)
    v6.AXTooltipOverlayButton = createElement_7("TextButton", v7)
    v4.AXTooltipContent = createElement_4(Content, v5, v6)

    return createElement(Root, v3, v4)
end