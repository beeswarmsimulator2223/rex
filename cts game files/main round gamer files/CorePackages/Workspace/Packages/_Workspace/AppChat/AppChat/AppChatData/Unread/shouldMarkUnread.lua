-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.AppChatData.Unread.shouldMarkUnread
-- Decompile time: 1.88 ms

local v1
local AppChat = script:FindFirstAncestor("AppChat")

require(AppChat.AppChatData.Types)

local getMessageSentUnixSeconds = require(AppChat.Utils.getMessageSentUnixSeconds)

return function(a1, a2, a3)
    -- Line: 7
    -- upvalues: getMessageSentUnixSeconds (val)
    -- types: a1: table, a2: number, a3: string
    local sender_user_id, v1
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        v1 = getMessageSentUnixSeconds(j)
        sender_user_id = j.sender_user_id or j.senderTargetId

        if v1 ~= nil
            and v4 < v1
            and sender_user_id ~= nil
            and tostring(sender_user_id) ~= v5
            and j.is_badgeable == true then
            return true
        end
    end

    return false
end