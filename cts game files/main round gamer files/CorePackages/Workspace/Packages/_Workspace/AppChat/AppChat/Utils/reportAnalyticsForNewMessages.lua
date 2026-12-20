-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.reportAnalyticsForNewMessages
-- Decompile time: 1.55 ms

local Players = game:GetService("Players")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Analytics = require(Parent.Analytics).Analytics
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local RoactChatAnalytics = require(AppChat.LegacyAnalytics.RoactChatAnalytics)
local filterForLinksWithPolicy = require(AppChat.Components.ChatConversation.Utils.filterForLinksWithPolicy)
local EnumMessageTypes = require(AppChat.Components.ChatConversation.EnumMessageTypes)

return function(a1, a2, a3)
    -- Line: 13
    -- upvalues: Analytics (val), RbxAnalyticsService (val), Players (val), RoactChatAnalytics (val)
    -- upvalues: EnumMessageTypes (val), filterForLinksWithPolicy (val)
    local v1 = if not a3 then
        RoactChatAnalytics.new(Analytics.new(RbxAnalyticsService), (tostring(Players.LocalPlayer.UserId)))
    else
        a3

    if a1.messageType ~= EnumMessageTypes.PlainText then
        if a1.messageType == EnumMessageTypes.Link then
            v1:loadGameLinkCardInChat(a2, a1.gameLink.universeId)
        end

        return
    end

    for k, v in pairs(filterForLinksWithPolicy(a1)) do
        if v.messageType == EnumMessageTypes.Link then
            v1:loadGameLinkCardInChat(a2, v.placeId)
        end
    end
end