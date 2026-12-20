-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EventReceivers.shouldHideFriendsChatToast
-- Decompile time: 2.99 ms

local HttpService = game:GetService("HttpService")

local function isOneToOneChatToast(a1) -- Line: 19; types: a1: table
    local content = a1.content

    if content ~= nil and content.currentState ~= nil and content.states ~= nil then
        local v1 = content.states[content.currentState]

        if v1 ~= nil and v1.visualItems ~= nil then
            local v2 = 0

            for i, j in v1.visualItems do
                if j.thumbnail ~= nil then
                    v2 = v2 + 1
                end
            end

            return v2 == 1
        end

        return false
    end

    return false
end

return function(a1, a2)
    -- Line: 39
    -- upvalues: isOneToOneChatToast (val), HttpService (val)
    -- types: a1: table?, a2: string?
    if a1 ~= nil and a2 ~= nil then
        local content = a1.content
        local clientEventsPayload = if not content then
            a1.clientEventsPayload
        else
            content.clientEventsPayload
        local sender_id = clientEventsPayload
            and (clientEventsPayload.sender_id or clientEventsPayload.sender_userid)

        if sender_id ~= nil
            and isOneToOneChatToast(a1)
            and a2 == ("friends:%*"):format((tostring(sender_id))) then
            return true
        end

        local conversation_id = clientEventsPayload

        if conversation_id then
            conversation_id = clientEventsPayload.conversation_id
        end

        if conversation_id == a2 then
            return true
        end

        if type(conversation_id) ~= "string" then
            return false
        end

        local success, err = pcall(function() -- Line: 63; upvalues: HttpService (upval), conversation_id (val)
            return HttpService:JSONDecode(conversation_id)
        end)
        local v1 = success

        if v1 then
            v1 = false

            if type(err) == "table" then
                v1 = err.conversationId == a2
            end
        end

        return v1
    end

    return false
end