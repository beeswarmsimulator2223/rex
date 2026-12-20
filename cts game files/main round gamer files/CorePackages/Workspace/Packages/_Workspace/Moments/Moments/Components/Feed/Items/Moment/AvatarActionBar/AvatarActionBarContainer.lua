-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.AvatarActionBar.AvatarActionBarContainer
-- Decompile time: 1.06 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)
local AvatarActionBar = require(script.Parent.AvatarActionBar)
local useAvatarActionBarViewModel = require(script.Parent.useAvatarActionBarViewModel)

return React.memo(function(a1)
    -- Line: 16
    -- upvalues: useAvatarActionBarViewModel (val), React (val), AvatarActionBar (val)
    return React.createElement(AvatarActionBar, (useAvatarActionBarViewModel(a1)))
end)