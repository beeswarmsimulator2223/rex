-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.PlayButtonMuteToggle
-- Decompile time: 1.41 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local FeedMuteToggleContainer = require(Moments.Components.FeedMuteToggle.FeedMuteToggleContainer)
local View = Foundation.View

return function() -- Line: 12; upvalues: React (val), View (val), FeedMuteToggleContainer (val)
    return React.createElement(
        View,
        {tag = "position-top-center anchor-bottom-center auto-xy padding-bottom-large"},
        {
            Toggle = React.createElement(
                FeedMuteToggleContainer,
                {placement = "PlayButton"}
            ),
        }
    )
end