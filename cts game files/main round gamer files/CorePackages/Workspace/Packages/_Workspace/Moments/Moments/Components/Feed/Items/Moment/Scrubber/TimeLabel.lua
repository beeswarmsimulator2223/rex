-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.Scrubber.TimeLabel
-- Decompile time: 2.00 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(script.Parent.Parent.Hooks.useMomentProgress)

local getColorStyleWithTransparency = require(Moments.Utils.getColorStyleWithTransparency)
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens

local function formatTime(a1) -- Line: 13; types: a1: number
    local v1 = math.max(0, a1)
    return string.format("%d:%02d", math.floor(v1 / 60), (math.floor(v1 % 60)))
end

return React.memo(function(a1)
    -- Line: 28
    -- upvalues: useTokens (val), formatTime (val), getColorStyleWithTransparency (val), React (val), Text (val)
    -- types: a1: table
    local u2 = useTokens()
    return React.createElement(
        Text,
        {
            tag = "auto-xy text-label-medium content-emphasis",
            Text = a1.progress:map(function(a1) -- Line: 31; upvalues: formatTime (upval)
                local format = string.format
                local v1 = math.max(0, a1.time)

                return format("%s / %s", string.format("%d:%02d", math.floor(v1 / 60), (math.floor(v1 % 60))), formatTime(a1.duration))
            end),
            textStyle = a1.animationRatio:map(function(a1)
                -- Line: 35
                -- upvalues: getColorStyleWithTransparency (upval), u2 (val)
                -- types: a1: number
                return getColorStyleWithTransparency(u2.Color.Content.Emphasis, 1 - a1)
            end),
            LayoutOrder = a1.LayoutOrder,
        }
    )
end)