-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useCallbackWithDynamicConversationId
-- Decompile time: 3.04 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.Models.ConversationChannels)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local useGetConversationFromId = require(AppChat.Hooks.useGetConversationFromId)
local useGetOneToOneFriendIdFromConversationId = require(AppChat.Hooks.useGetOneToOneFriendIdFromConversationId)

return function(a1, a2)
    -- Line: 25
    -- upvalues: useGetConversationFromId (val), useGetOneToOneFriendIdFromConversationId (val), React (val), Cryo (val)
    -- types: a1: function, a2: string
    local v1 = useGetConversationFromId(a2)
    local v2 = v1 ~= nil
    local u10 = useGetOneToOneFriendIdFromConversationId(a2)
    local u15 = v1

    if u15 then
        u15 = false

        if v1.source == "friends" then
            u15 = u10
        end
    end

    local u21 = v1

    if u21 then
        u21 = false

        if v1.source ~= "friends" then
            u21 = a2
        end
    end

    local v3 = {a1, a2, u15, u21, u10}

    return (React.useCallback(
        function(a1_2)
            -- Line: 35
            -- upvalues: a1 (val), Cryo (upval), u21 (val), a2 (val), u15 (val), u10 (val)
            -- types: a1_2: userdata
            return a1(
                (Cryo.Dictionary.union(
                    a1_2 or {},
                    {
                        conversationId = if not u21 then nil else a2,
                        friendId = if not u15 then nil else u10,
                    }
                ))
            )
        end,
        v3
    )), v2
end