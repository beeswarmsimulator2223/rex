-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Thunks.ApiSendGameInvite
-- Decompile time: 1.98 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local Requests = require(CorePackages.Workspace.Packages.Http).Requests
local DEPRECATED_ChatSendMessage = Requests.DEPRECATED_ChatSendMessage
local DEPRECATED_ChatStartOneToOneConversation = Requests.DEPRECATED_ChatStartOneToOneConversation
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local DEPRECATED_ChatSendGameLinkMessage = Requests.DEPRECATED_ChatSendGameLinkMessage

return function(a1, a2, a3)
    -- Line: 17
    -- upvalues: Players (val), RobloxTranslator (val), DEPRECATED_ChatStartOneToOneConversation (val)
    -- upvalues: DEPRECATED_ChatSendMessage (val), DEPRECATED_ChatSendGameLinkMessage (val)
    local UserId = Players.LocalPlayer.UserId
    local u14 = RobloxTranslator:FormatByKey(
        "Feature.SettingsHub.Message.InviteToGameTitle",
        {PLACENAME = a3.name}
    )

    return function(a1_2)
        -- Line: 26
        -- upvalues: DEPRECATED_ChatStartOneToOneConversation (upval), a1 (val), a2 (val), UserId (val)
        -- upvalues: DEPRECATED_ChatSendMessage (upval), u14 (ref), a3 (val), DEPRECATED_ChatSendGameLinkMessage (upval)
        return (DEPRECATED_ChatStartOneToOneConversation(a1, a2, UserId)):andThen(function(a1_2)
            -- Line: 27
            -- upvalues: DEPRECATED_ChatSendMessage (upval), a1 (upval), u14 (upval), a2 (upval), a3 (upval)
            -- upvalues: DEPRECATED_ChatSendGameLinkMessage (upval)
            local conversation = a1_2.responseBody.conversation
            return (DEPRECATED_ChatSendMessage(a1, conversation.id, u14, nil, true, a2)):andThen(function()
                -- Line: 30
                -- upvalues: conversation (val), a3 (upval), DEPRECATED_ChatSendGameLinkMessage (upval), a1 (upval)
                -- upvalues: a2 (upval)
                return (DEPRECATED_ChatSendGameLinkMessage(a1, conversation.id, a3.universeId, nil, true, a2, a3.universeRootPlaceId)):andThen(function(a1)
                    -- Line: 31
                    -- upvalues: conversation (upval), a3 (upval)
                    return {
                        resultType = a1.responseBody.resultType,
                        conversationId = conversation.id,
                        placeId = a3.universeRootPlaceId,
                    }
                end)
            end)
        end)
    end
end