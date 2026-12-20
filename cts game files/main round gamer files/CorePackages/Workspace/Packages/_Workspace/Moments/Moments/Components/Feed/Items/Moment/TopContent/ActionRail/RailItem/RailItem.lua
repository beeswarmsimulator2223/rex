-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.TopContent.ActionRail.RailItem.RailItem
-- Decompile time: 3.93 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local Foundation = require(Parent.Foundation)
local getColorStyleWithTransparency = require(Moments.Utils.getColorStyleWithTransparency)
local FFlagMomentsActionRailSpacing = require(Moments.Flags.FFlagMomentsActionRailSpacing)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens

local function formatCount(a1, a2) -- Line: 35; types: a1: number?, a2: boolean
    if a1 == nil then
        return ""
    end

    local v1 = if not (a1 >= 1000000) then
        if not (a1 >= 1000) then tostring(a1) else string.format("%.1fK", a1 / 1000)
    else
        string.format("%.1fM", a1 / 1000000)

    if a2 then
        return (("%*+"):format(v1))
    end

    return v1
end

return React.memo(function(a1)
    -- Line: 50
    -- upvalues: ReactUtils (val), useTokens (val), getColorStyleWithTransparency (val)
    -- upvalues: FFlagMomentsActionRailSpacing (val), React (val), View (val), Icon (val), IconSize (val), Text (val)
    -- upvalues: formatCount (val)
    -- types: a1: table
    local count = a1.count
    local v1 = ReactUtils.createNextOrder()
    local u6 = useTokens()
    local v2 = a1.animationRatio:map(function(a1)
        -- Line: 56
        -- upvalues: getColorStyleWithTransparency (upval), u6 (val)
        -- types: a1: number
        return getColorStyleWithTransparency(u6.Color.Content.Emphasis, a1)
    end)
    local createElement = React.createElement
    local v3 = {
        LayoutOrder = a1.LayoutOrder,
        tag = if not FFlagMomentsActionRailSpacing then
            "col align-x-center align-y-center gap-xsmall size-1200-1200 radius-medium"
        else
            "col align-x-center align-y-center gap-small size-1200-1200 auto-xy radius-medium",
        isDisabled = a1.isDisabled,
        onActivated = a1.onActivated,
        ref = a1.nativeRef,
        testId = a1.testId,
    }
    local v4 = {}
    local v5 = if type(a1.slot) ~= "string" then
        React.createElement(
            View,
            {tag = "auto-xy", Active = a1.isDisabled ~= false, LayoutOrder = v1()},
            a1.slot
        )
    else
        React.createElement(
            Icon,
            {LayoutOrder = v1(), name = a1.slot, size = IconSize.Large, style = v2}
        )
    v4.Slot = v5
    v4.Count = if not count then
        nil
    else
        React.createElement(
            Text,
            {
                tag = "auto-xy text-caption-large text-align-x-center content-emphasis",
                LayoutOrder = v1(),
                Text = count:map(function(a1_2) -- Line: 90; upvalues: formatCount (upval), a1 (val); types: a1_2: number?
                    return (formatCount(a1_2, a1.countIsCapped == true))
                end),
                Visible = count:map(function(a1) -- Line: 93; types: a1: number?
                    return a1 ~= nil
                end),
                textStyle = v2,
            }
        )

    return createElement(View, v3, v4)
end)