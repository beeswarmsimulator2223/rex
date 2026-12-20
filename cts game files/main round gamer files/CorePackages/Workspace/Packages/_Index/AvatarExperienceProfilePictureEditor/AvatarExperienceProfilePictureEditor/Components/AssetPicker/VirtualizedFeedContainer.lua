-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.AssetPicker.VirtualizedFeedContainer
-- Decompile time: 0.53 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")).Parent
local React = require(Parent.React)
local VirtualizedFeedView = require(script.Parent.VirtualizedFeedView)
local useVirtualizedFeedViewModel = require(script.Parent.useVirtualizedFeedViewModel)

return function(a1) -- Line: 10; upvalues: useVirtualizedFeedViewModel (val), React (val), VirtualizedFeedView (val)
    return React.createElement(VirtualizedFeedView, (useVirtualizedFeedViewModel(a1)))
end