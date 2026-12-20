-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Thunks.ApiFetchUsersFriends
-- Decompile time: 4.15 ms

local CorePackages = game:GetService("CorePackages")
local Requests = (require(CorePackages.Workspace.Packages.Http)).Requests
local Promise = require(CorePackages.Packages.Promise)
local ApiFetchUsersPresences = require(CorePackages.Workspace.Packages.UserLib).Thunks.ApiFetchUsersPresences
local DEPRECATED_UsersGetFriends = Requests.DEPRECATED_UsersGetFriends
local FetchUserFriendsStarted = require(CorePackages.Workspace.Packages.LegacyFriendsRodux).Actions.FetchUserFriendsStarted
local FetchUserFriendsFailed = require(CorePackages.Workspace.Packages.LegacyFriendsRodux).Actions.FetchUserFriendsFailed
local FetchUserFriendsCompleted = require(CorePackages.Workspace.Packages.LegacyFriendsRodux).Actions.FetchUserFriendsCompleted
local UserModel = require(CorePackages.Workspace.Packages.UserLib).Models.UserModel
local UpdateUsers = require(CorePackages.Workspace.Packages.UserLib).Thunks.UpdateUsers
local GetFFlagInviteListRerank = (require(CorePackages.Workspace.Packages.SharedFlags)).GetFFlagInviteListRerank

return function(a1, a2, a3, a4)
    -- Line: 16
    -- upvalues: FetchUserFriendsStarted (val), DEPRECATED_UsersGetFriends (val), GetFFlagInviteListRerank (val)
    -- upvalues: UserModel (val), UpdateUsers (val), ApiFetchUsersPresences (val), FetchUserFriendsCompleted (val)
    -- upvalues: Promise (val), FetchUserFriendsFailed (val)
    return function(a1_2)
        -- Line: 17
        -- upvalues: FetchUserFriendsStarted (upval), a2 (val), DEPRECATED_UsersGetFriends (upval), a1 (val), a4 (val)
        -- upvalues: GetFFlagInviteListRerank (upval), UserModel (upval), UpdateUsers (upval)
        -- upvalues: ApiFetchUsersPresences (upval), FetchUserFriendsCompleted (upval), Promise (upval)
        -- upvalues: FetchUserFriendsFailed (upval)
        a1_2:dispatch((FetchUserFriendsStarted(a2)))
        return (((DEPRECATED_UsersGetFriends(a1, a2, a4)):andThen(function(a1)
            -- Line: 21
            -- upvalues: GetFFlagInviteListRerank (upval), UserModel (upval), a1_2 (val), UpdateUsers (upval)
            local v1, v2
            local v3 = {}
            local v4 = {}

            for k, v in pairs(a1.responseBody.data) do
                v2 = tostring(v.id)
                v.isFriend = true

                if GetFFlagInviteListRerank() then
                    v.friendRank = k
                end

                v1 = UserModel.fromDataTable(v)
                table.insert(v3, v2)

                v4[v1.id] = v1
            end

            a1_2:dispatch((UpdateUsers(v4)))

            return v3
        end)):andThen(function(a1_3) -- Line: 43; upvalues: a1_2 (val), ApiFetchUsersPresences (upval), a1 (upval)
            return a1_2:dispatch((ApiFetchUsersPresences(a1, a1_3)))
        end)):andThen(
            function(a1)
                -- Line: 46
                -- upvalues: a1_2 (val), FetchUserFriendsCompleted (upval), a2 (upval), Promise (upval)
                a1_2:dispatch((FetchUserFriendsCompleted(a2)))
                return Promise.resolve(a1)
            end,
            function(a1)
                -- Line: 50
                -- upvalues: a1_2 (val), FetchUserFriendsFailed (upval), a2 (upval), Promise (upval)
                a1_2:dispatch((FetchUserFriendsFailed(a2, a1)))
                return Promise.reject(a1)
            end
        )
    end
end