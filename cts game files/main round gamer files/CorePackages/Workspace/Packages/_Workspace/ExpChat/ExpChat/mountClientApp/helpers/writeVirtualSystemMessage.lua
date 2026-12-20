-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.mountClientApp.helpers.writeVirtualSystemMessage
-- Decompile time: 1.52 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Actions = ExpChat.Actions
local MarkChannelUnreadForSystemMessage = require(Actions.MarkChannelUnreadForSystemMessage)
local shouldSuppressUnreadForTabMetadata = require(ExpChat.shouldSuppressUnreadForTabMetadata)
local FFlagExpChatUnreadTabIndicatorV2Window = require(ExpChat.Flags.FFlagExpChatUnreadTabIndicatorV2Window)

return function(a1, a2)
    -- Line: 40
    -- upvalues: shouldSuppressUnreadForTabMetadata (val), FFlagExpChatUnreadTabIndicatorV2Window (val)
    -- upvalues: MarkChannelUnreadForSystemMessage (val)
    -- types: a1: table, a2: table
    a1.messagesStore.addSystemMessage(a2.text, a2.channelName, a2.metadata, a2.postProcessMessage, a2.isError, a2.textChannel)
    a1.resetTextTransparency(a2.channelName)

    if a1.suppressWelcomeMessageTabUnread and shouldSuppressUnreadForTabMetadata(a2.metadata) then
        return
    end

    if a1.channelTabsStore then
        a1.channelTabsStore.markChannelUnread(a2.channelName)
        return
    end

    if FFlagExpChatUnreadTabIndicatorV2Window then
        a1.store:dispatch((MarkChannelUnreadForSystemMessage(a2.text, a2.channelName, a2.metadata)))
    end
end