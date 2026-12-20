-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarPreview.AvatarPreviewView
-- Decompile time: 2.18 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local Foundation = require(Parent.Foundation)
local ModelViewport = require(Parent.ModelViewport)
local React = require(Parent.React)
local View = Foundation.View
local Loading = Foundation.Loading

return function(a1)
    -- Line: 21
    -- upvalues: React (val), View (val), ModelViewport (val), Loading (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "size-full",
            testId = "avatar-workshop-avatar-preview-view",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            SceneContainer = React.createElement(
                View,
                {
                    tag = "size-full",
                    testId = "avatar-workshop-avatar-preview-scene",
                    Visible = not a1.isLoading,
                },
                {
                    Scene = React.createElement(
                        ModelViewport.ModelViewportView,
                        {sceneRefs = a1.sceneRefs, inputHandlers = a1.inputHandlers}
                    ),
                }
            ),
            LoadingContainer = if not a1.isLoading then
                nil
            else
                React.createElement(
                    View,
                    {tag = "row align-x-center align-y-center size-full"},
                    {Loading = React.createElement(Loading)}
                ),
        }
    )
end