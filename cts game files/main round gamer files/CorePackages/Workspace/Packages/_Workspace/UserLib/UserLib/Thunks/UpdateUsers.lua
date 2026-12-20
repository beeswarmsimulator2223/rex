-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Thunks.UpdateUsers
-- Decompile time: 6.08 ms

local UserLib = script:FindFirstAncestor("UserLib")
local Parent = UserLib.Parent
local User = require(UserLib.Models.User)
local AddUsers = require(UserLib.Actions.AddUsers)
local SetFriendCount = require(Parent.LegacyFriendsRodux).Actions.SetFriendCount
local FFlagRemoveUnusedFriendCountRoduxSlice = (require(Parent.SharedFlags)).FFlagRemoveUnusedFriendCountRoduxSlice

return function(a1)
    -- Line: 10
    -- upvalues: User (val), AddUsers (val), FFlagRemoveUnusedFriendCountRoduxSlice (val), SetFriendCount (val)
    return function(a1_2)
        -- Line: 11
        -- upvalues: a1 (val), User (upval), AddUsers (upval), FFlagRemoveUnusedFriendCountRoduxSlice (upval)
        -- upvalues: SetFriendCount (upval)
        local id, isFriend, v1, v2, v3
        local v4 = 0
        local v5 = {}
        local v6 = a1_2

        for k, v in pairs(a1) do
            v3 = false
            id = v.id
            isFriend = v.isFriend
            v1 = 0

            assert(typeof(isFriend) == "boolean", "Expected isFriend to be a string")

            v2 = v6:getState().Users[id]

            if not v2 then
                v3 = true
                v1 = if not isFriend then 0 else 1
            elseif not User.compare(v2, v) then
                v3 = true

                if v2.isFriend ~= isFriend then
                    v1 = if not isFriend then -1 else 1
                end
            end

            if v3 then
                v4 = v4 + v1
                v5[id] = v
            end
        end

        if next(v5) then
            v6:dispatch((AddUsers(v5)))
        end

        if not FFlagRemoveUnusedFriendCountRoduxSlice and v4 ~= 0 then
            local FriendCount = (v6:getState()).FriendCount
            v6:dispatch((SetFriendCount(FriendCount + v4)))
        end
    end
end