-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Thunks.HydrateFollowingStatuses
-- Decompile time: 2.84 ms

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
        local v1 = a1_2:getState() or {}
        local u13 = getDeepValue(v1, string.format("%s.Friends.followings.followingStatuses", RODUX_KEY))

        if not u13 then
            u13 = {}
        end

        return hydrateEmptyIdsHelper({
            ids = a1,
            selector = function(a1) -- Line: 24; upvalues: u13 (val)
                return u13[a1]
            end,
            hydrate = function(a1) -- Line: 27; upvalues: a1_2 (val), FriendsNetworking (upval)
                return a1_2:dispatch(
                    (FriendsNetworking.GetFollowingExists.API({targetUserIds = a1}))
                )
            end,
        })
    end
end