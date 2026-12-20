-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.CaughtUp.CaughtUpItem
-- Decompile time: 1.02 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useFeed = (require(Moments.Components.Feed.FeedContext)).useFeed
local View = Foundation.View

return function(a1) -- Line: 20; upvalues: useFeed (val), React (val), View (val); types: a1: table
    return React.createElement(
        View,
        {
            tag = "col align-x-center align-y-center size-full padding-xlarge clip bg-surface-0",
            testId = "--moments-feed-caught-up-page",
            LayoutOrder = a1.LayoutOrder,
        },
        {Content = (useFeed()).caughtUpState}
    )
end