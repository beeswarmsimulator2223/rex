-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Analytics.useAnalytics
-- Decompile time: 2.11 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local RoactChatAnalyticsContext = require(script.Parent.RoactChatAnalyticsContext)

return function() -- Line: 8; upvalues: React (val), RoactChatAnalyticsContext (val)
    return React.useContext(RoactChatAnalyticsContext)
end