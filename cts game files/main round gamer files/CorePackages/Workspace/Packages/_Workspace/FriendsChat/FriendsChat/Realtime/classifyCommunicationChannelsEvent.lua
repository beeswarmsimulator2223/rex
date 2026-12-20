-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Realtime.classifyCommunicationChannelsEvent
-- Decompile time: 0.98 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
local CommunicationChannelsTypes = require(Parent.AppChat.CommunicationChannelsTypes)
local u10 = {kind = "ignore"}
local u11 = {
    MessageCreated = "fetchMessage",
    SystemMessageCreated = "fetchMessage",
    ChannelDeleted = "removeConversation",
    RemovedFromChannel = "removeConversation",
    ChannelArchived = "removeConversation",
    ChannelUpdated = "fetchConversationDetails",
    ParticipantsAdded = "fetchConversationDetails",
    ParticipantsRemoved = "fetchConversationDetails",
    ChannelMetadataUpdated = "fetchConversationDetails",
    AddedToChannel = "fetchConversationDetails",
    ChannelCreated = "fetchConversationDetails",
    ChannelUnarchived = "fetchConversationDetails",
    ChannelMarkedRead = "fetchConversationDetails",
}

return function(a1) -- Line: 66; upvalues: u10 (val), CommunicationChannelsTypes (val), u11 (val)
    if a1 == nil
        or a1.ChannelVertical ~= "PlatformChat"
        or table.find(CommunicationChannelsTypes.ChannelTypeAllowlist, a1.ChannelType) == nil then
        return u10
    end

    local v1 = u11[a1.Type]

    if v1 == nil then
        return u10
    end

    local ChannelId = a1.ChannelId

    if ChannelId ~= nil and ChannelId ~= "" then
        return {kind = v1, channelId = ChannelId}
    end

    return u10
end