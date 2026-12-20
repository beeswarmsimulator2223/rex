-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.getMessageSentUnixSeconds
-- Decompile time: 0.90 ms

local AppChat = script:FindFirstAncestor("AppChat")
local getMessageSentDateTime = require(AppChat.Utils.getMessageSentDateTime)
local getUnixTimestampSeconds = require(AppChat.Utils.getUnixTimestampSeconds)

return function(a1) -- Line: 6; upvalues: getUnixTimestampSeconds (val), getMessageSentDateTime (val)
    return getUnixTimestampSeconds(getMessageSentDateTime(a1))
end