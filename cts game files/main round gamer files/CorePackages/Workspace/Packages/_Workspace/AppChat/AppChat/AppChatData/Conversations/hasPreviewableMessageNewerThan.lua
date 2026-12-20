-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.AppChatData.Conversations.hasPreviewableMessageNewerThan
-- Decompile time: 1.41 ms

local AppChat = script:FindFirstAncestor("AppChat")
require(AppChat.AppChatData.Types)

local getMessageSentDateTime = require(AppChat.Utils.getMessageSentDateTime)
local getUnixTimestampMillis = require(AppChat.Utils.getUnixTimestampMillis)
local isMessagePreviewable = require(AppChat.Utils.isMessagePreviewable)

return function(a1, a2)
    -- Line: 9
    -- upvalues: isMessagePreviewable (val), getUnixTimestampMillis (val), getMessageSentDateTime (val)
    -- types: a1: table, a2: number
    for i, j in a1 do
        if j ~= nil
            and isMessagePreviewable(j)
            and a2 < (getUnixTimestampMillis(getMessageSentDateTime(j)) or 0) then
            return true
        end
    end

    return false
end