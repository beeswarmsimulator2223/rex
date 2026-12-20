-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceNavigation.AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
-- Decompile time: 1.83 ms

local AvatarExperienceNavigation = script:FindFirstAncestor("AvatarExperienceNavigation")
local Parent = AvatarExperienceNavigation.Parent
local React = require(Parent.React)
local ArgCheck = require(Parent.ArgCheck)
local AvatarRouteContext = require(AvatarExperienceNavigation.AvatarRoute.Context.AvatarRouteContext)

require(AvatarExperienceNavigation.AvatarRoute.Types)

return function() -- Line: 16; upvalues: React (val), AvatarRouteContext (val), ArgCheck (val)
    return ArgCheck.isNotNil(React.useContext(AvatarRouteContext), "AvatarRouteContext")
end