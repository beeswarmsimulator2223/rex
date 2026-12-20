-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.TimeLimit.MomentsTimeLimitView
-- Decompile time: 1.33 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local FeedMessageView = require(Moments.Components.Feed.FeedMessageView)
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 22
    -- upvalues: useTokens (val), React (val), FeedMessageView (val), BuilderIcons (val)
    -- types: a1: table
    return React.createElement(
        FeedMessageView,
        {
            tilted = true,
            frameRadiusTag = "radius-small",
            testId = "moments-time-limit",
            iconName = BuilderIcons.Icon.LockClosed,
            iconSize = (useTokens()).Size.Size_1600,
            title = a1.title,
            description = a1.description,
        }
    )
end