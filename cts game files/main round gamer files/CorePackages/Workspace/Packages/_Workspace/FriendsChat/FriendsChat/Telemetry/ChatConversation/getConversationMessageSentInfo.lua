-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Telemetry.ChatConversation.getConversationMessageSentInfo
-- Decompile time: 1.64 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
local SendMessageError = require(Parent.AppChat.SendMessageError)

return function(a1, a2) -- Line: 27; upvalues: SendMessageError (val); types: a2: string
    local v1 = {messageSentResult = SendMessageError.OtherFailure, recipientIds = a2}

    if a1 == nil then
        v1.messageSentResult = SendMessageError.NoResponse
        return v1
    end

    local StatusCode = a1.StatusCode or a1.responseCode

    if StatusCode == 409 then
        v1.messageSentResult = SendMessageError.Conflict
        return v1
    end

    if a1.responseBody == nil then
        v1.messageSentResult = SendMessageError.NoResponseBody
        return v1
    end

    local messages = a1.responseBody.messages

    if messages ~= nil and #messages ~= 0 then
        local v2 = messages[1]

        if v2.status == nil then
            v1.messageSentResult = SendMessageError.NoMessageStatus
            return v1
        end

        v1.messageSentResult = v2.status
        v1.messageId = v2.id

        return v1
    end

    v1.messageSentResult = SendMessageError.NoMessages

    return v1
end