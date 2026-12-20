-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.Conversations.Selectors.selectConversations
-- Decompile time: 1.93 ms

local AppChat = script:FindFirstAncestor("AppChat")
local getDeepValue = require(AppChat.Utils.getDeepValue)
local populateConversationWithState = require(AppChat.Conversations.populateConversationWithState)

local function conversationSortPredicate(a1, a2) -- Line: 7
    if a1.unixTime and a2.unixTime then
        return a2.unixTime < a1.unixTime
    end

    if not a1.unixTime and not a2.unixTime then
        return (string.lower(a1.title)) < string.lower(a2.title)
    end

    local unixTime_2 = a1.unixTime or a2.unixTime

    return unixTime_2 == a1.unixTime
end

local u14 = nil
local u15 = nil

return function(a1)
    -- Line: 19
    -- upvalues: getDeepValue (val), u14 (ref), u15 (ref), populateConversationWithState (val)
    -- upvalues: conversationSortPredicate (val)
    local v1 = getDeepValue(a1, "ChatAppReducer.Conversations")

    if not v1 then
        return {}
    end

    if v1 == u14 then
        return u15
    end

    local v2 = {}

    for k, v in pairs(v1) do
        table.insert(v2, (populateConversationWithState(a1, v)))
    end

    table.sort(v2, conversationSortPredicate)

    u14 = v1
    u15 = v2

    return v2
end