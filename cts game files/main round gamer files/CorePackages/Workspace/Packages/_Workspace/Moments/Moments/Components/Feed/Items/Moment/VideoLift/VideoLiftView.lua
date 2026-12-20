-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.VideoLift.VideoLiftView
-- Decompile time: 1.67 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local View = Foundation.View
local MediaSurfaceContext = MomentsCommon.Media.MediaSurfaceContext
local u21 = Vector2.new(0.5, 0.5)

return function(a1)
    -- Line: 23
    -- upvalues: React (val), View (val), u21 (val), MediaSurfaceContext (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "size-full",
            testId = "--moments-item-video-lift",
            onAbsolutePositionChanged = a1.onItemRectChanged,
            onAbsoluteSizeChanged = a1.onItemRectChanged,
        },
        {
            Media = React.createElement(
                View,
                {
                    testId = "--moments-item-video-lift-media",
                    AnchorPoint = u21,
                    Position = a1.position,
                    Size = a1.size,
                },
                {
                    Surface = React.createElement(
                        MediaSurfaceContext.Provider,
                        {value = a1.mediaSurface},
                        a1.children
                    ),
                }
            ),
        }
    )
end