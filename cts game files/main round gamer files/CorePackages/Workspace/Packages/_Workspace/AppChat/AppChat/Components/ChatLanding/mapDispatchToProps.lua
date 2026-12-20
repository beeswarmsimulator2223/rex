-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.mapDispatchToProps
-- Decompile time: 1.58 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local RoactPaginator = require(AppChat.SocialLibraries).RoactPaginator
local Promise = require(Parent.Promise)
local fetchConversationsByPage = require(AppChat.Conversations.Thunks.fetchConversationsByPage)

return function(a1)
    -- Line: 9
    -- upvalues: RoactPaginator (val), fetchConversationsByPage (val), Promise (val)
    -- types: a1: function
    local v1 = {}

    v1[RoactPaginator.fetchInit] = function() -- Line: 11; upvalues: a1 (val), fetchConversationsByPage (upval)
        return a1(fetchConversationsByPage())
    end

    v1[RoactPaginator.fetchWithCursor] = function(a1_2)
        -- Line: 15
        -- upvalues: Promise (upval), a1 (val), fetchConversationsByPage (upval)
        return Promise.new(function(a1_3)
            -- Line: 16
            -- upvalues: a1 (upval), fetchConversationsByPage (upval), a1_2 (val)
            coroutine.wrap(function()
                -- Line: 17
                -- upvalues: a1 (upval), fetchConversationsByPage (upval), a1_2 (upval), a1_3 (val)
                local v1, v2, v3 = a1(fetchConversationsByPage(a1_2)):await()

                if v1 then
                    a1_3(v2, v3)
                    return
                end

                a1_3(nil, a1_2)
            end)()
        end)
    end

    return v1
end