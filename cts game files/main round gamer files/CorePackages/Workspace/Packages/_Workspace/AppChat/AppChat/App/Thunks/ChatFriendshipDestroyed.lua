-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.Thunks.ChatFriendshipDestroyed
-- Decompile time: 1.46 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local AppCommonLib = require(Parent.AppCommonLib)
local UserLib = require(Parent.UserLib)
local Immutable = AppCommonLib.Immutable
local UpdateUsers = UserLib.Thunks.UpdateUsers
local GetConversationMetadata = AppChatNetworking.rodux.GetConversationMetadata

return function(a1) -- Line: 14; upvalues: Immutable (val), UpdateUsers (val), GetConversationMetadata (val)
    return function(a1_2)
        -- Line: 15
        -- upvalues: a1 (val), Immutable (upval), UpdateUsers (upval), GetConversationMetadata (upval)
        local v1 = a1_2:getState().Users[a1]

        if v1 then
            local v2 = Immutable.Set(v1, "isFriend", false)
            a1_2:dispatch(
                (UpdateUsers({v2}))
            )

            a1_2:dispatch((GetConversationMetadata.API()))
        end
    end
end