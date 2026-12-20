-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Contexts.ProfileAnalyticsContext
-- Decompile time: 1.76 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)

require(ProfilePlatform.Analytics.EventNames)

return React.createContext({
    fireAnalyticsEvent = function() -- Line: 31
    end,
    scrollViewPositionChangedSignal = (require(Parent.AppCommonLib)).Signal.new(),
})