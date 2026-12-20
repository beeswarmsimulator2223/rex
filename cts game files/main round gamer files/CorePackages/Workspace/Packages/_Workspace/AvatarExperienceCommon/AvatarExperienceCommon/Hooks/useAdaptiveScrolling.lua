-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Hooks.useAdaptiveScrolling
-- Decompile time: 0.71 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
local React = require(Parent.React)
local AdaptiveScrollingContext = require(script.Parent.AdaptiveScrollingContext)

return function() -- Line: 15; upvalues: React (val), AdaptiveScrollingContext (val)
    return React.useContext(AdaptiveScrollingContext)
end