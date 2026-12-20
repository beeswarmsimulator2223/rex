-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Telemetry.Telemetry
-- Decompile time: 0.68 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)

return {
    new = SocialLuaAnalytics.Telemetry.new,
    contexts = SocialLuaAnalytics.Analytics.Enums.Contexts,
}