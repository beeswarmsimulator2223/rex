-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.useFetchAllOlderMessages
-- Decompile time: 4.25 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local ExpChatShared = require(Parent.ExpChatShared)
local Promise = require(Parent.Promise)
local fetchOlderMessages = require(Parent.AppChat.fetchOlderMessages)
local FIntAppChatGetAllMessagesDepth = require(Parent.AppChat.FIntAppChatGetAllMessagesDepth)
local u28 = ExpChatShared.Logger:new(script.Name)

return function(a1, a2)
    -- Line: 18
    -- upvalues: React (val), FIntAppChatGetAllMessagesDepth (val), Promise (val), fetchOlderMessages (val), u28 (val)
    -- types: a1: string, a2: boolean
    local v1, u6 = React.useState(nil)
    local v2 = {a1, a2}

    React.useEffect(
        function()
            -- Line: 21
            -- upvalues: a2 (val), FIntAppChatGetAllMessagesDepth (upval), Promise (upval), fetchOlderMessages (upval)
            -- upvalues: a1 (val), u28 (upval), u6 (val)
            local fetchFrom, v1

            if not a2 then
                return
            end

            local u1 = false

            function fetchFrom(a1_2)
                -- Line: 26
                -- upvalues: u1 (ref), FIntAppChatGetAllMessagesDepth (upval), Promise (upval)
                -- upvalues: fetchOlderMessages (upval), a1 (upval), fetchFrom (val)
                -- types: a1_2: number
                if not u1 and not (FIntAppChatGetAllMessagesDepth <= a1_2) then
                    return (fetchOlderMessages(a1)):andThen(function(a1)
                        -- Line: 30
                        -- upvalues: fetchFrom (upval), a1_2 (val)
                        if a1.response == nil then
                            return nil
                        end

                        return fetchFrom(a1_2 + 1)
                    end)
                end

                return Promise.resolve()
            end

            if u1 then
                v1 = Promise.resolve()
            elseif not (FIntAppChatGetAllMessagesDepth <= 0) then
                v1 = fetchOlderMessages(a1)
                local u8 = 0
                v1 = v1:andThen(function(a1) -- Line: 30; upvalues: fetchFrom (val), u8 (val)
                    if a1.response == nil then
                        return nil
                    end

                    return fetchFrom(u8 + 1)
                end)
            else
                v1 = Promise.resolve()
            end

            v1 = v1:catch(function(a1_2) -- Line: 39; upvalues: u1 (ref), u28 (upval), a1 (upval)
                if not u1 then
                    u28:warning((("Failed to fetch older messages for %*: %*"):format(a1, (tostring(a1_2)))))
                end
            end)
            v1:finally(function() -- Line: 44; upvalues: u1 (ref), u6 (upval), a1 (upval)
                if not u1 then
                    u6(a1)
                end
            end)

            return function() -- Line: 49; upvalues: u1 (ref)
                u1 = true
            end
        end,
        v2
    )

    return not a2 or v1 == a1
end