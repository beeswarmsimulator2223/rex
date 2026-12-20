-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Thunks.HydrateFriendStatuses
-- Decompile time: 2.04 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local FriendsNetworking = require(UserSearch.Networking.FriendsNetworking)
local RODUX_KEY = (require(UserSearch.Common.Constants)).RODUX_KEY
local getDeepValue = require(Parent.LuaSocialLibrariesDeps).SocialLibraries.config({}).Dictionary.getDeepValue
local hydrateEmptyIdsHelper = (require(Parent.SocialCommon)).Utils.hydrateEmptyIdsHelper

return function(a1)
    -- Line: 14
    -- upvalues: getDeepValue (val), RODUX_KEY (val), hydrateEmptyIdsHelper (val), FriendsNetworking (val)
    -- types: a1: table
    return function(a1_2)
        -- Line: 15
        -- upvalues: getDeepValue (upval), RODUX_KEY (upval), hydrateEmptyIdsHelper (upval), a1 (val)
        -- upvalues: FriendsNetworking (upval)
        local u4 = a1_2:getState()

        if not u4 then
            u4 = {}
        end

        local u13 = getDeepValue(u4, string.format("%s.Friends.friendshipStatus", RODUX_KEY))

        if not u13 then
            u13 = {}
        end

        return hydrateEmptyIdsHelper({
            ids = a1,
            selector = function(a1) -- Line: 21; upvalues: u13 (val)
                return u13[a1]
            end,
            hydrate = function(a1) -- Line: 24; upvalues: a1_2 (val), FriendsNetworking (upval), u4 (val)
                return a1_2:dispatch(
                    (FriendsNetworking.GetFriendshipStatuses.API({currentUserId = u4.LocalUserId, targetUserIds = a1}))
                )
            end,
        })
    end
end