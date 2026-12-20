-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.BackgroundHighlight.BackgroundHighlightContainer
-- Decompile time: 1.01 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
local React = require(Parent.React)
local BackgroundHighlight = require(script.Parent.BackgroundHighlight)
local useBackgroundHighlightProps = require(script.Parent.useBackgroundHighlightProps)

return function(a1) -- Line: 11; upvalues: useBackgroundHighlightProps (val), React (val), BackgroundHighlight (val)
    return React.createElement(BackgroundHighlight, (useBackgroundHighlightProps(a1)))
end