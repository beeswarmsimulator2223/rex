-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useGetOneToOneFriendIdFromConversationId
-- Decompile time: 1.44 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useGetConversationFromId = require(AppChat.Hooks.useGetConversationFromId)
local getOtherParticipants = require(AppChat.Conversations.getOtherParticipants)

return function(a1)
    -- Line: 8
    -- upvalues: useLocalUserId (val), useGetConversationFromId (val), getOtherParticipants (val)
    -- types: a1: string?
    local v1 = useLocalUserId()
    local v2 = useGetConversationFromId(a1)

    if a1 and v1 then
        if not v2 or v2.type ~= "one_to_one" then
            return nil
        end

        local v3 = getOtherParticipants(v2, v1)

        if #v3 ~= 1 then
            return nil
        end

        return v3[1]
    end

    return nil
end