-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.HeaderBar.getFriendsChatHeaderProps
-- Decompile time: 1.25 ms

local ExpChatConversationListAdapter = require(script.Parent.Parent.ConversationList.ExpChatConversationListAdapter)

local function getParticipantUserIds(a1) -- Line: 24; types: a1: table
    local v1
    local v2 = {}
    local participants = a1.participants

    if participants == nil then
        return v2
    end

    for i, j in participants do
        v1 = tonumber(j)

        if v1 ~= nil then
            table.insert(v2, v1)
        end
    end

    return v2
end

return function(a1, a2)
    -- Line: 40
    -- upvalues: getParticipantUserIds (val), ExpChatConversationListAdapter (val)
    -- types: a1: table, a2: number
    return {
        participantUserIds = getParticipantUserIds(a1),
        titleText = ExpChatConversationListAdapter.getConversationTitle(a1),
    }
end