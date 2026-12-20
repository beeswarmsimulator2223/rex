-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.VideoScrim
-- Decompile time: 1.80 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local getColorStyleWithTransparency = require(Moments.Utils.getColorStyleWithTransparency)
local MomentContext = require(script.Parent.MomentContext)
local useTokens = Foundation.Hooks.useTokens
local useSignalState = SignalsReact.useSignalState

return React.memo(function(a1)
    -- Line: 29
    -- upvalues: useTokens (val), MomentContext (val), useSignalState (val), getColorStyleWithTransparency (val)
    -- upvalues: React (val)
    -- types: a1: table
    local u2 = useTokens()
    local v1 = MomentContext.useMoment()

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = u2.Color.Common.Scrim.Color3,
            BackgroundTransparency = v1.animationRatio:map(function(a1)
                -- Line: 35
                -- upvalues: getColorStyleWithTransparency (upval), u2 (val)
                -- types: a1: number
                return getColorStyleWithTransparency(u2.Color.Common.Scrim, 1 - a1).Transparency
                    or 0
            end),
            Active = useSignalState(v1.store.getIsScrubbing),
            ZIndex = a1.ZIndex,
        }
    )
end)