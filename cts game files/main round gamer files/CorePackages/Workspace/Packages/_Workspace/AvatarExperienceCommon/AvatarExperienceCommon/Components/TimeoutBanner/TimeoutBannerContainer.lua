-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.TimeoutBanner.TimeoutBannerContainer
-- Decompile time: 0.80 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
local React = require(Parent.React)
local useTimeoutBannerProps = require(script.Parent.useTimeoutBannerProps)
local TimeoutBanner = require(script.Parent.TimeoutBanner)

return React.memo(function(a1) -- Line: 16; upvalues: useTimeoutBannerProps (val), React (val), TimeoutBanner (val)
    return React.createElement(TimeoutBanner, (useTimeoutBannerProps(a1)))
end)