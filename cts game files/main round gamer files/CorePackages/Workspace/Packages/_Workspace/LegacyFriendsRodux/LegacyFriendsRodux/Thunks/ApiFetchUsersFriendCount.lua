-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LegacyFriendsRodux.LegacyFriendsRodux.Thunks.ApiFetchUsersFriendCount
-- Decompile time: 2.38 ms

local LegacyFriendsRodux = script:FindFirstAncestor("LegacyFriendsRodux")
local Parent = LegacyFriendsRodux.Parent
local UsersGetFriendCount = require(LegacyFriendsRodux.Requests).UsersGetFriendCount
local SetFriendCount = require(LegacyFriendsRodux.Actions).SetFriendCount
local isNewFriendsEndpointsEnabled = require(Parent.SharedFlags).isNewFriendsEndpointsEnabled
local FFlagRemoveUnusedFriendCountRoduxSlice = (require(Parent.SharedFlags)).FFlagRemoveUnusedFriendCountRoduxSlice

return function(a1)
    -- Line: 10
    -- upvalues: UsersGetFriendCount (val), FFlagRemoveUnusedFriendCountRoduxSlice (val)
    -- upvalues: isNewFriendsEndpointsEnabled (val), SetFriendCount (val)
    return function(a1_2)
        -- Line: 11
        -- upvalues: UsersGetFriendCount (upval), a1 (val), FFlagRemoveUnusedFriendCountRoduxSlice (upval)
        -- upvalues: isNewFriendsEndpointsEnabled (upval), SetFriendCount (upval)
        return (UsersGetFriendCount(a1)):andThen(function(a1)
            -- Line: 12
            -- upvalues: FFlagRemoveUnusedFriendCountRoduxSlice (upval), isNewFriendsEndpointsEnabled (upval)
            -- upvalues: a1_2 (val), SetFriendCount (upval)
            local responseBody = a1.responseBody

            if not FFlagRemoveUnusedFriendCountRoduxSlice then
                if not isNewFriendsEndpointsEnabled() then
                    if responseBody.success and responseBody.count then
                        a1_2:dispatch((SetFriendCount(responseBody.count)))
                    end
                elseif responseBody.count then
                    a1_2:dispatch((SetFriendCount(responseBody.count)))
                end
            end

            return responseBody.count
        end)
    end
end