-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.CustomMessageEntryContainer
-- Decompile time: 1.86 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local EnumCustomEntryTypes = require(AppChat.Components.ChatConversation.EnumCustomEntryTypes)
local OsaContextCardOneToOneContainer = require(AppChat.Components.ChatConversation.ConversationCards.OsaContextCardOneToOneContainer)

return React.memo(function(a1)
    -- Line: 15
    -- upvalues: EnumCustomEntryTypes (val), React (val), OsaContextCardOneToOneContainer (val)
    -- types: a1: table
    if a1.customEntryType == EnumCustomEntryTypes.OsaContextCardOneToOne then
        return (React.createElement(
            OsaContextCardOneToOneContainer,
            {conversationId = a1.conversationId, openViewProfile = a1.openViewProfile}
        ))
    end

    return nil
end)