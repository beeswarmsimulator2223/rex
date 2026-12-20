-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Analytics.EditProfileAnalyticsContext
-- Decompile time: 0.46 ms

local Parent = script:FindFirstAncestor("EditProfile").Parent
return (require(Parent.React)).createContext({fireAnalyticsEvent = (require(Parent.Dash)).noop})