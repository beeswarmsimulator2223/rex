-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.getOsaParticipantUserId
-- Decompile time: 1.57 ms

local getLocalUserId = require(script.Parent.Parent.Utils.getLocalUserId)

local function getOtherParticipantUserId(a1) -- Line: 5; upvalues: getLocalUserId (val); types: a1: table?
    if a1 == nil then
        return nil
    end

    local v1 = getLocalUserId()
    local v2 = if v1 == nil then nil else tostring(v1)

    for i, j in a1 do
        if tostring(j) ~= v2 then
            return (tostring(j))
        end
    end

    return nil
end

return function(a1) -- Line: 19; upvalues: getOtherParticipantUserId (val)
    local v1 = a1

    if v1 then
        v1 = false

        if a1.type == "one_to_one" then
            v1 = true

            if a1.source ~= "friends" then
                v1 = true

                if a1.osaAcknowledgementStatus ~= "acknowledged" then
                    v1 = a1.osaAcknowledgementStatus == "unacknowledged"
                end
            end
        end
    end

    if v1 and a1 then
        return (getOtherParticipantUserId(a1.participants))
    end

    return nil
end