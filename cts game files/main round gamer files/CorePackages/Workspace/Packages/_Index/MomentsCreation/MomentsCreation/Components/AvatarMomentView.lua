-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.AvatarMomentView
-- Decompile time: 0.79 ms

local Parent = script:FindFirstAncestor("MomentsCreation").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View

return function(a1) -- Line: 21; upvalues: React (val), View (val); types: a1: table
    return React.createElement(
        View,
        {tag = "size-full", onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged},
        {
            Media = React.createElement(
                "ViewportFrame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1),
                    ref = a1.viewportFrameRef,
                },
                {
                    WorldModel = React.createElement(
                        "WorldModel",
                        {ref = a1.worldModelRef}
                    ),
                }
            ),
            Overlay = React.createElement(
                View,
                {tag = "size-full", ZIndex = 2},
                a1.children
            ),
        }
    )
end