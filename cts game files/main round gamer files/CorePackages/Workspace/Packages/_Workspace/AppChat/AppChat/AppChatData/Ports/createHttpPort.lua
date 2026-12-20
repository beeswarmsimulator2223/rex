-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.AppChatData.Ports.createHttpPort
-- Decompile time: 6.70 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local AppChatNetworking = require(Parent.AppChatNetworking)

require(Parent.Http)
require(Parent.LuauPolyfill)

return function(a1) -- Line: 63; upvalues: AppChatNetworking (val); types: a1: function?
    local http = AppChatNetworking.http

    local function requestFor(a1_2) -- Line: 66; upvalues: a1 (val); types: a1_2: string
        if a1 == nil then
            return nil
        end

        return function(a1_3, a2, a3) -- Line: 70; upvalues: a1 (upval), a1_2 (val); types: a1_3: string, a2: string
            return a1(a1_2, a1_3, a2, a3)
        end
    end

    return {
        SendChatTextMessage = function(a1_2, a2, a3) -- Line: 76; upvalues: http (val), a1 (val)
            local v1
            local SendChatTextMessage = http.SendChatTextMessage

            if a1 ~= nil then
                local u7 = "SendChatTextMessage"

                function v1(a1_2, a2, a3)
                    -- Line: 70
                    -- upvalues: a1 (upval), u7 (val)
                    -- types: a1_2: string, a2: string
                    return a1(u7, a1_2, a2, a3)
                end
            else
                v1 = nil
            end

            return SendChatTextMessage(v1, a1_2, a2, a3)
        end,
        GetConversationMessages = function(a1_2, a2) -- Line: 79; upvalues: http (val), a1 (val)
            local v1
            local GetConversationMessages = http.GetConversationMessages

            if a1 ~= nil then
                local u6 = "GetConversationMessages"

                function v1(a1_2, a2, a3)
                    -- Line: 70
                    -- upvalues: a1 (upval), u6 (val)
                    -- types: a1_2: string, a2: string
                    return a1(u6, a1_2, a2, a3)
                end
            else
                v1 = nil
            end

            return GetConversationMessages(v1, a1_2, a2)
        end,
        GetUserConversations = function(a1_2) -- Line: 82; upvalues: http (val), a1 (val)
            local v1
            local GetUserConversations = http.GetUserConversations

            if a1 ~= nil then
                local u5 = "GetUserConversations"

                function v1(a1_2, a2, a3)
                    -- Line: 70
                    -- upvalues: a1 (upval), u5 (val)
                    -- types: a1_2: string, a2: string
                    return a1(u5, a1_2, a2, a3)
                end
            else
                v1 = nil
            end

            return GetUserConversations(v1, a1_2)
        end,
        GetConversations = function(a1_2, a2) -- Line: 85; upvalues: http (val), a1 (val)
            local v1
            local GetConversations = http.GetConversations

            if a1 ~= nil then
                local u6 = "GetConversations"

                function v1(a1_2, a2, a3)
                    -- Line: 70
                    -- upvalues: a1 (upval), u6 (val)
                    -- types: a1_2: string, a2: string
                    return a1(u6, a1_2, a2, a3)
                end
            else
                v1 = nil
            end

            return GetConversations(v1, a1_2, a2)
        end,
        SearchConversations = function(a1_2, a2, a3) -- Line: 88; upvalues: http (val), a1 (val)
            local v1
            local SearchConversations = http.SearchConversations

            if a1 ~= nil then
                local u7 = "SearchConversations"

                function v1(a1_2, a2, a3)
                    -- Line: 70
                    -- upvalues: a1 (upval), u7 (val)
                    -- types: a1_2: string, a2: string
                    return a1(u7, a1_2, a2, a3)
                end
            else
                v1 = nil
            end

            return SearchConversations(v1, a1_2, a2, a3)
        end,
        CreateConversation = function(a1_2, a2, a3) -- Line: 91; upvalues: http (val), a1 (val)
            local v1
            local CreateConversation = http.CreateConversation

            if a1 ~= nil then
                local u7 = "CreateConversation"

                function v1(a1_2, a2, a3)
                    -- Line: 70
                    -- upvalues: a1 (upval), u7 (val)
                    -- types: a1_2: string, a2: string
                    return a1(u7, a1_2, a2, a3)
                end
            else
                v1 = nil
            end

            return CreateConversation(v1, a1_2, a2, a3)
        end,
        MarkConversationRead = function(a1_2) -- Line: 99; upvalues: http (val), a1 (val)
            local v1
            local MarkConversationRead = http.MarkConversationRead

            if a1 ~= nil then
                local u5 = "MarkConversationRead"

                function v1(a1_2, a2, a3)
                    -- Line: 70
                    -- upvalues: a1 (upval), u5 (val)
                    -- types: a1_2: string, a2: string
                    return a1(u5, a1_2, a2, a3)
                end
            else
                v1 = nil
            end

            return MarkConversationRead(v1, a1_2)
        end,
        ClearGlobalUnreadCount = function() -- Line: 102; upvalues: http (val), a1 (val)
            local v1
            local ClearGlobalUnreadCount = http.ClearGlobalUnreadCount

            if a1 ~= nil then
                local u4 = "ClearGlobalUnreadCount"

                function v1(a1_2, a2, a3)
                    -- Line: 70
                    -- upvalues: a1 (upval), u4 (val)
                    -- types: a1_2: string, a2: string
                    return a1(u4, a1_2, a2, a3)
                end
            else
                v1 = nil
            end

            return ClearGlobalUnreadCount(v1)
        end,
        RecordModalSequenceResponse = function(a1_2) -- Line: 105; upvalues: http (val), a1 (val)
            local v1
            local RecordModalSequenceResponse = http.RecordModalSequenceResponse

            if a1 ~= nil then
                local u5 = "RecordModalSequenceResponse"

                function v1(a1_2, a2, a3)
                    -- Line: 70
                    -- upvalues: a1 (upval), u5 (val)
                    -- types: a1_2: string, a2: string
                    return a1(u5, a1_2, a2, a3)
                end
            else
                v1 = nil
            end

            return RecordModalSequenceResponse(v1, a1_2)
        end,
        GetMetadata = function() -- Line: 108; upvalues: http (val), a1 (val)
            local v1
            local GetMetadata = http.GetMetadata

            if a1 ~= nil then
                local u4 = "GetMetadata"

                function v1(a1_2, a2, a3)
                    -- Line: 70
                    -- upvalues: a1 (upval), u4 (val)
                    -- types: a1_2: string, a2: string
                    return a1(u4, a1_2, a2, a3)
                end
            else
                v1 = nil
            end

            return GetMetadata(v1)
        end,
    }
end