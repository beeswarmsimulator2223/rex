-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.multiGetConversationDetails
-- Decompile time: 3.42 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local Cryo = require(Parent.Cryo)
local Promise = require(Parent.Promise)
local processConversations = require(script.Parent.processConversations)

return function(a1)
    -- Line: 15
    -- upvalues: Promise (val), AppChatNetworking (val), Cryo (val), processConversations (val)
    return function(a1_2)
        -- Line: 16
        -- upvalues: a1 (val), Promise (upval), AppChatNetworking (upval), Cryo (upval), processConversations (upval)
        if a1 and #a1 ~= 0 then
            local v1
            local v2 = {}
            local GET_CONVERSATIONS = AppChatNetworking.Constants.PageSize.GET_CONVERSATIONS
            local v3 = #a1

            for i = 1, v3, GET_CONVERSATIONS do
                v1 = Cryo.List.getRange(a1, i, i + GET_CONVERSATIONS - 1)
                table.insert(v2, (a1_2:dispatch((AppChatNetworking.rodux.MultiGetConversationDetails.API(v1)))))
            end

            return ((Promise.all(v2)):andThen(function(a1) -- Line: 26; upvalues: Cryo (upval)
                return Cryo.List.foldLeft(
                    a1,
                    function(a1, a2) -- Line: 27; upvalues: Cryo (upval)
                        local responseBody = a2
                            and a2.responseBody and a2.responseBody.conversations

                        if not responseBody then
                            return a1
                        end

                        return Cryo.List.join(a1, responseBody)
                    end,
                    {}
                )
            end)):tap(function(a1) -- Line: 35; upvalues: a1_2 (val), processConversations (upval)
                a1_2:dispatch((processConversations(a1)))
            end)
        end

        return Promise.resolve({})
    end
end