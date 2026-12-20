-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.MessageFtuxTooltip.MessageFtuxTooltip
-- Decompile time: 5.41 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local GetTextSize = require(Parent.Style).GetTextSize
local Enums = Foundation.Enums
local useMessageFtuxTooltip = require(script.Parent.useMessageFtuxTooltip)
local MessageFtuxTooltipVariant = require(script.Parent.MessageFtuxTooltipVariant)
local u30 = {isReversed = false, variant = MessageFtuxTooltipVariant.None}

local function u32(a1)
    -- Line: 31
    -- upvalues: Cryo (val), u30 (val), Foundation (val), useMessageFtuxTooltip (val), React (val), GetTextSize (val)
    -- upvalues: Enums (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.union(u30, a1)
    local u10 = Foundation.Hooks.useTokens()
    local u13 = useMessageFtuxTooltip(u6.variant)
    local u17, u18 = React.useState(false)
    local v1, u23 = React.useState(false)
    local useEffect = React.useEffect
    local v2 = {u13.text, u10, u6.messageRef}

    useEffect(
        function() -- Line: 38; upvalues: u10 (val), GetTextSize (upval), u13 (val), u18 (val), u6 (val), u23 (val)
            local TitleSmall = u10.Typography.TitleSmall
            local v1 = GetTextSize(u13.text, TitleSmall.FontSize, TitleSmall.Font, Vector2.new(10000, 10000)).X
                + u10.Padding.Small * 2

            u18(if not u6.messageRef.current then false else u6.messageRef.current.AbsoluteSize.X < v1)
            u23(true)
        end,
        v2
    )

    local useMemo = React.useMemo
    v2 = {u17, u6.isReversed, u10}
    local v3, v4 = useMemo(
        function() -- Line: 50; upvalues: u17 (val), u6 (val), Enums (upval), u10 (val)
            local Start = if not u17 then
                if not u6.isReversed then
                    Enums.PopoverAlign.Start
                else
                    Enums.PopoverAlign.End
            else
                if not u6.isReversed then
                    Enums.PopoverAlign.End
                else
                    Enums.PopoverAlign.Start

            if u17 then
                return Start, 0
            end

            if u6.isReversed then
                return Start, u10.Padding.Medium
            end

            return Start, -u10.Padding.Medium
        end,
        v2
    )

    if not u13.isDismissed then
        return (React.createElement(
            Foundation.Popover.Root,
            {isOpen = v1},
            {
                Anchor = React.createElement(
                    Foundation.Popover.Anchor,
                    {anchorRef = u6.messageRef}
                ),
                Content = React.createElement(
                    Foundation.Popover.Content,
                    {
                        hasArrow = true,
                        side = {
                            position = Foundation.Enums.PopoverSide.Bottom,
                            offset = -u10.Padding.Small,
                        },
                        align = {position = v3, offset = v4},
                        radius = Foundation.Enums.Radius.Small,
                        backgroundStyle = u10.Color.Content.Emphasis,
                        onPressedOutside = u13.handleDismiss,
                    },
                    {
                        TooltipText = React.createElement(
                            Foundation.Text,
                            {
                                tag = "auto-xy padding-x-small padding-y-xsmall text-title-small content-inverse-emphasis",
                                Text = u13.text,
                            }
                        ),
                    }
                ),
            }
        ))
    end

    return nil
end

return React.memo(function(a1)
    -- Line: 90
    -- upvalues: u30 (val), MessageFtuxTooltipVariant (val), React (val), u32 (val)
    -- types: a1: table
    local variant = a1.variant or u30.variant

    if variant == MessageFtuxTooltipVariant.None then
        return nil
    end

    return (React.createElement(u32, a1))
end)