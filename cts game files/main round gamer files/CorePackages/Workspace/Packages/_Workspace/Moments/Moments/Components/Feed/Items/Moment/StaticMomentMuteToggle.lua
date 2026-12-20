-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.StaticMomentMuteToggle
-- Decompile time: 1.79 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local PlayButtonMuteToggle = require(script.Parent.PlayButtonMuteToggle)
local PlaybackToggleIndicatorLayout = require(script.Parent.PlaybackToggleIndicatorLayout)
local View = Foundation.View

return function()
    -- Line: 13
    -- upvalues: React (val), View (val), PlaybackToggleIndicatorLayout (val), PlayButtonMuteToggle (val)
    return React.createElement(
        View,
        {
            tag = "position-center-center anchor-center-center",
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(PlaybackToggleIndicatorLayout.CIRCLE_SIZE, PlaybackToggleIndicatorLayout.CIRCLE_SIZE),
            ZIndex = PlaybackToggleIndicatorLayout.ZINDEX,
        },
        {MuteToggle = React.createElement(PlayButtonMuteToggle)}
    )
end