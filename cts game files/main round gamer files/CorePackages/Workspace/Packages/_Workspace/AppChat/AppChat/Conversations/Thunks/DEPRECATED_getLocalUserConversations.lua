-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.DEPRECATED_getLocalUserConversations
-- Decompile time: 1.47 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local NetworkingChat = require(AppChat.Http.NetworkingChat)
local Promise = require(Parent.Promise)
local RoduxNetworking = require(AppChat.Http.RoduxNetworking)
local processConversations = require(script.Parent.processConversations)

return function(a1, a2)
    -- Line: 10
    -- upvalues: NetworkingChat (val), RoduxNetworking (val), Promise (val), processConversations (val)
    return function(a1_2)
        -- Line: 11
        -- upvalues: NetworkingChat (upval), a1 (val), RoduxNetworking (upval), Promise (upval), a2 (val)
        -- upvalues: processConversations (upval)
        if (NetworkingChat.GetUserConversations.getStatus(a1_2:getState(), a1))
            == RoduxNetworking.Enum.NetworkStatus.Fetching then
            return Promise.resolve()
        end

        return ((a1_2:dispatch((NetworkingChat.GetUserConversations.API(a1, a2)))):andThen(function(a1)
            -- Line: 20
            -- upvalues: a1_2 (val), processConversations (upval)
            a1_2:dispatch((processConversations(a1.responseBody)))
        end)):catch(function(a1) -- Line: 25
            warn("NetworkingChat failure in DEPRECATED_getLocalUserConversations, Status: " .. tostring(a1))
        end)
    end
end