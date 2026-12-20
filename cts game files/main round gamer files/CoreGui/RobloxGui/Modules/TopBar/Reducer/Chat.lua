-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Reducer.Chat
-- Decompile time: 3.47 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Parent_2 = script.Parent.Parent

if require(Parent_2.Flags.FFlagTopBarDeprecateChatRodux) then
    return nil
end

local Actions = script.Parent.Parent.Actions
local UpdateChatMessages = require(Actions.UpdateChatMessages)
local UpdateUnreadMessagesBadge = require(Actions.UpdateUnreadMessagesBadge)
local UpdateChatVisible = require(Actions.UpdateChatVisible)
local SetCanChat = require(Actions.SetCanChat)
local createReducer = Rodux.createReducer
local v1 = {}

v1[UpdateUnreadMessagesBadge.name] = function(a1, a2) -- Line: 28
    if a1.visible then
        return {visible = true, lastReadMessages = 0, unreadMessages = 0, canChat = a1.canChat}
    end

    return {
        visible = false,
        lastReadMessages = 0,
        canChat = a1.canChat,
        unreadMessages = a2.messages,
    }
end

v1[UpdateChatMessages.name] = function(a1, a2) -- Line: 46
    if a1.visible then
        return {
            visible = true,
            unreadMessages = 0,
            canChat = a1.canChat,
            lastReadMessages = a2.messages,
        }
    end

    return {
        visible = false,
        canChat = a1.canChat,
        lastReadMessages = a1.lastReadMessages,
        unreadMessages = a2.messages - a1.lastReadMessages,
    }
end

v1[UpdateChatVisible.name] = function(a1, a2) -- Line: 64
    if a2.visible then
        return {
            visible = true,
            unreadMessages = 0,
            canChat = a1.canChat,
            lastReadMessages = a1.lastReadMessages + a1.unreadMessages,
        }
    end

    return {
        visible = false,
        canChat = a1.canChat,
        lastReadMessages = a1.lastReadMessages,
        unreadMessages = a1.unreadMessages,
    }
end

v1[SetCanChat.name] = function(a1, a2) -- Line: 82
    return {
        canChat = a2.canChat,
        visible = a1.visible,
        lastReadMessages = a1.lastReadMessages,
        unreadMessages = a1.unreadMessages,
    }
end

return (createReducer(
    {canChat = false, visible = true, lastReadMessages = 0, unreadMessages = 0},
    v1
))