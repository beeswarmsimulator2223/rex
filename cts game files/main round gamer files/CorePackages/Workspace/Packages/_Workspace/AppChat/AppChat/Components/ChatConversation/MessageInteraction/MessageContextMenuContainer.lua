-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.MessageInteraction.MessageContextMenuContainer
-- Decompile time: 3.15 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local MessageContextMenu = require(script.Parent.MessageContextMenu)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useGetConversationFromId = require(AppChat.Hooks.useGetConversationFromId)
local u28 = {messageId = "", conversationId = ""}

function MessageContextMenuContainer(a1)
    -- Line: 32
    -- upvalues: Cryo (val), u28 (val), useGetConversationFromId (val), useLocalUserId (val), React (val)
    -- upvalues: MessageContextMenu (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.union(u28, a1)
    local v2 = useGetConversationFromId(v1.conversationId)
    local v3 = nil

    if v2 and v2.messages then
        v3 = v2.messages:Get(v1.messageId)
    end

    local v4 = useLocalUserId()

    if v3 then
        return React.createElement(
            MessageContextMenu,
            Cryo.Dictionary.union(
                v1,
                {message = v3, userOwnsMessage = v3.senderTargetId == v4}
            )
        )
    end

    return nil
end

return React.memo(MessageContextMenuContainer)