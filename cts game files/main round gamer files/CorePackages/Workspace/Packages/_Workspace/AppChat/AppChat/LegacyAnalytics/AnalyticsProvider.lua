-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.LegacyAnalytics.AnalyticsProvider
-- Decompile time: 33.87 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Roact = require(Parent.Roact)
local Analytics = require(Parent.Analytics).Analytics
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local RoactChatAnalytics = require(script.Parent.RoactChatAnalytics)
local AnalyticsContext = require(AppChat.LegacyAnalytics.AnalyticsContext)

return function(a1)
    -- Line: 17
    -- upvalues: Analytics (val), RbxAnalyticsService (val), Roact (val), AnalyticsContext (val)
    -- upvalues: RoactChatAnalytics (val)
    -- types: a1: table
    return Roact.createElement(
        AnalyticsContext.Provider,
        {
            value = RoactChatAnalytics.new(Analytics.new(RbxAnalyticsService), a1.localUserId),
        },
        Roact.oneChild(a1[Roact.Children])
    )
end