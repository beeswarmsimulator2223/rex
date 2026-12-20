-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.VideoLift.VideoLiftContainer
-- Decompile time: 1.04 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)
local VideoLiftView = require(script.Parent.VideoLiftView)
local useVideoLiftViewModel = require(script.Parent.useVideoLiftViewModel)

return function(a1)
    -- Line: 19
    -- upvalues: useVideoLiftViewModel (val), React (val), VideoLiftView (val)
    -- types: a1: table
    local v1 = useVideoLiftViewModel(a1.feedItemId)
    return React.createElement(
        VideoLiftView,
        {
            size = v1.size,
            position = v1.position,
            mediaSurface = v1.mediaSurface,
            onItemRectChanged = v1.onItemRectChanged,
        },
        a1.children
    )
end