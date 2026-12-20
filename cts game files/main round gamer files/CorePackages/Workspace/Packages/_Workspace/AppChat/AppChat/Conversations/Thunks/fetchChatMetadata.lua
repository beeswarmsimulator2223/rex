-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.fetchChatMetadata
-- Decompile time: 3.06 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local GetAppLoadedStore = require(AppChat.Stores.GetAppLoadedStore)
local RoactChatAnalytics = require(AppChat.LegacyAnalytics.RoactChatAnalytics)
local u21 = (require(AppChat.Logger)):new(script.Name)
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local u33 = require(Parent.Analytics).Analytics.new(RbxAnalyticsService)
local AppChatNetworking = require(Parent.AppChatNetworking)

return function()
    -- Line: 13
    -- upvalues: u21 (val), AppChatNetworking (val), RoactChatAnalytics (val), u33 (val), GetAppLoadedStore (val)
    u21:info("Fetching chat metadata...")
    return function(a1)
        -- Line: 16
        -- upvalues: AppChatNetworking (upval), u21 (upval), RoactChatAnalytics (upval), u33 (upval)
        -- upvalues: GetAppLoadedStore (upval)
        local LocalUserId = a1:getState().LocalUserId
        return ((a1:dispatch((AppChatNetworking.rodux.GetMetadata.API()))):andThen(function(a1)
            -- Line: 20
            -- upvalues: u21 (upval), LocalUserId (val), RoactChatAnalytics (upval), u33 (upval)
            -- upvalues: GetAppLoadedStore (upval)
            local isChatEnabled = a1.responseBody.isChatEnabled

            if not isChatEnabled then
                u21:info("Chat is disabled or privacy settings do not allow chat")
            else
                u21:info("Chat is enabled and privacy settings allow chat")

                if LocalUserId then
                    RoactChatAnalytics.new(u33, LocalUserId):userLoadedChat()
                end
            end

            GetAppLoadedStore(false).setAppLoaded(isChatEnabled)

            return isChatEnabled
        end)):catch(function(a1) -- Line: 37; upvalues: u21 (upval)
            u21:warning("FetchChatData failed with error: {}", (tostring(a1)))
        end)
    end
end