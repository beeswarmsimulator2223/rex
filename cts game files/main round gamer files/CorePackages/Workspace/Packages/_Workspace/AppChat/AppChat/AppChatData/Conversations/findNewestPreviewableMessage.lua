-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.AppChatData.Conversations.findNewestPreviewableMessage
-- Decompile time: 2.06 ms

local AppChat = script:FindFirstAncestor("AppChat")
require(AppChat.AppChatData.Types)

local getMessageSentDateTime = require(AppChat.Utils.getMessageSentDateTime)
local getUnixTimestampSeconds = require(AppChat.Utils.getUnixTimestampSeconds)
local isMessagePreviewable = require(AppChat.Utils.isMessagePreviewable)

return function(a1, a2)
    -- Line: 15
    -- upvalues: isMessagePreviewable (val), getMessageSentDateTime (val), getUnixTimestampSeconds (val)
    -- types: a1: table, a2: number
    local v1, v2
    local v3 = nil
    local v4 = a2

    for i, j in a1 do
        if j ~= nil and isMessagePreviewable(j) then
            v2 = getMessageSentDateTime(j)
            v1 = getUnixTimestampSeconds(v2)

            if v1 ~= nil and v4 < v1 then
                v4 = v1
                v3 = {messageId = j.id, sentDateTime = v2, sentUnixSeconds = v1}
            end
        end
    end

    return v3
end