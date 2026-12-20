-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useRecordModalSequenceResponseForConversation
-- Decompile time: 1.73 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useGetOneToOneFriendIdFromConversationId = require(AppChat.Hooks.useGetOneToOneFriendIdFromConversationId)
local useGetConversationFromId = require(AppChat.Hooks.useGetConversationFromId)
local AppChatNetworking = require(Parent.AppChatNetworking)

return function(a1)
    -- Line: 11
    -- upvalues: useDispatch (val), useGetConversationFromId (val), useGetOneToOneFriendIdFromConversationId (val)
    -- upvalues: AppChatNetworking (val)
    -- types: a1: string?
    local u2 = useDispatch()
    local u5 = useGetConversationFromId(a1)
    local u8 = useGetOneToOneFriendIdFromConversationId(a1)

    return function(a1_2, a2, a3, a4)
        -- Line: 18
        -- upvalues: u5 (val), u8 (val), u2 (val), AppChatNetworking (upval), a1 (val)
        -- types: a3: string?
        if u5 and u5.source == "friends" and u8 then
            return u2(AppChatNetworking.rodux.RecordModalSequenceResponse.API(a1_2, a2, a3, a4, nil, u8))
        end

        return u2(AppChatNetworking.rodux.RecordModalSequenceResponse.API(a1_2, a2, a3, a4, a1))
    end
end