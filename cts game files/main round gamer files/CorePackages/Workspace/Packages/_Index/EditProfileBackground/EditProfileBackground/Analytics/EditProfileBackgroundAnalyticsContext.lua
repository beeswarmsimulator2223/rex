-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Analytics.EditProfileBackgroundAnalyticsContext
-- Decompile time: 0.54 ms

local Parent = script:FindFirstAncestor("EditProfileBackground").Parent
return (require(Parent.React)).createContext({fireAnalyticsEvent = (require(Parent.Dash)).noop})