-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.Components.Tooltip
-- Decompile time: 3.32 ms

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local Parent = AvatarExperienceControlBar.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Popover = Foundation.Popover
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens

require(AvatarExperienceControlBar.ControlBarTypes)

local CompactTooltipContent = require(script.Parent.CompactTooltipContent)
local FFlagMeProfileEntryTooltipEnabled = (require(Parent.AvatarExperienceFlags)).FFlagMeProfileEntryTooltipEnabled

return function(a1)
    -- Line: 17
    -- upvalues: useTokens (val), FFlagMeProfileEntryTooltipEnabled (val), PopoverSide (val), React (val), Popover (val)
    -- upvalues: PopoverAlign (val), Radius (val), CompactTooltipContent (val), Foundation (val)
    local v1, v2
    local u2 = useTokens()
    local v3 = FFlagMeProfileEntryTooltipEnabled and a1.compact == true
    local side = a1.side

    if not side then
        side = PopoverSide.Right
    end

    local v4 = nil

    if FFlagMeProfileEntryTooltipEnabled then
        local useMemo = React.useMemo
        v2 = {side, u2.Size.Size_150}
        v4 = useMemo(
            function() -- Line: 23; upvalues: side (val), u2 (val)
                return {position = side, offset = u2.Size.Size_150}
            end,
            v2
        )
        local useEffect = React.useEffect
        v2 = {a1.open, a1.onShown}

        useEffect(
            function() -- Line: 26; upvalues: a1 (val)
                if a1.open and a1.onShown then
                    a1.onShown()
                end
            end,
            v2
        )
    end

    local createElement = React.createElement
    local Root = Popover.Root
    v2 = {}
    v2.isOpen = a1.open or false
    local v5 = {
        Anchor = React.createElement(
            Popover.Anchor,
            {
                LayoutOrder = if not FFlagMeProfileEntryTooltipEnabled then nil else a1.LayoutOrder,
                Visible = if not FFlagMeProfileEntryTooltipEnabled then nil else a1.Visible,
            },
            a1.children
        ),
    }
    local createElement_3 = React.createElement
    local Content = Popover.Content
    local v6 = {}
    local align = a1.align or (if not v3 then PopoverAlign.Center else PopoverAlign.Start)
    v6.align = align
    v6.side = if not v3 then side else v4
    local Surface_0 = if not v3 then
        u2.Color.OverMedia.OverMedia_0
    else
        u2.Inverse.Surface.Surface_0
    v6.backgroundStyle = Surface_0
    local radius = a1.radius or (if not v3 then Radius.Small else Radius.Medium)
    v6.radius = radius
    v6.selectionGroup = if not v3 then nil else false

    if not v3 then
        v1 = React.createElement(
            Foundation.View,
            {tag = "col gap-small auto-xy padding-medium"},
            {
                Title = if not a1.titleText then
                    nil
                else
                    React.createElement(
                        Foundation.Text,
                        {tag = "auto-xy text-title-medium content-emphasis", Text = a1.titleText}
                    ),
                Subtitle = if not a1.bodyText then
                    nil
                else
                    React.createElement(
                        Foundation.Text,
                        {tag = "auto-xy text-body-small", Text = a1.bodyText}
                    ),
            }
        )
    else
        v1 = React.createElement(
            CompactTooltipContent,
            {bodyText = a1.bodyText, onDismiss = a1.onDismiss}
        )
    end

    v5.Content = createElement_3(Content, v6, v1)

    return createElement(Root, v2, v5)
end