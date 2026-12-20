-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Components.UserSearchHydrationLayer.UserSearchHydrationLayer
-- Decompile time: 4.93 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local useMatchSearchPagination = require(UserSearch.Utils.useMatchSearchPagination)
local usePaginatedProfileInsightsFetch = require(script.Parent.Parent.ProfileInsightsContextFetchWrapper.usePaginatedProfileInsightsFetch)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local NetworkingPresence = require(UserSearch.Networking.NetworkingPresence)

require(UserSearch.Common.LocalTypes)

local HydrateFollowingStatuses = require(UserSearch.Thunks.HydrateFollowingStatuses)
local FFlagPlayerSearchEnableOnlineFrequents = require(Parent.SharedFlags).FFlagPlayerSearchEnableOnlineFrequents
local FFlagPlayerSearchEnableOnlineFrequentsForAll = require(Parent.SharedFlags).FFlagPlayerSearchEnableOnlineFrequentsForAll
local FFlagUserSearchClassmatesInsight = require(Parent.SharedFlags).FFlagUserSearchClassmatesInsight
local FFlagUserSearchPresenceStoreMigration = require(UserSearch.Flags.FFlagUserSearchPresenceStoreMigration)
local FFlagSduiUserSearchTile = require(Parent.SharedFlags).FFlagSduiUserSearchTile
local u67 = require(Parent.DataHydration).Friends.FriendsStore.get()
local u75 = if not FFlagSduiUserSearchTile then
    nil
else
    require(Parent.DataHydration.Following).FollowingStore.get()
local u85 = if not FFlagSduiUserSearchTile then
    nil
else
    require(Parent.DataHydration.ProfileInsights).ProfileInsightsStore.get()

require(Parent.GraphQLServer)

return function(a1)
    -- Line: 51
    -- upvalues: useDispatch (val), useMatchSearchPagination (val), FFlagSduiUserSearchTile (val)
    -- upvalues: usePaginatedProfileInsightsFetch (val), FFlagPlayerSearchEnableOnlineFrequents (val)
    -- upvalues: FFlagPlayerSearchEnableOnlineFrequentsForAll (val), React (val), Cryo (val)
    -- upvalues: FFlagUserSearchPresenceStoreMigration (val), NetworkingPresence (val)
    -- upvalues: FFlagUserSearchClassmatesInsight (val), u75 (val), u85 (val), HydrateFollowingStatuses (val), u67 (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u6 = useMatchSearchPagination({users = a1.users})
    local v1 = {}

    if not FFlagSduiUserSearchTile then
        local v2 = {}
        local users = a1.users or {}
        v2.users = users
        v2.searchKeyword = a1.searchParameters.searchKeyword
        v2.rankingStrategy = if not FFlagPlayerSearchEnableOnlineFrequents then
            if not FFlagPlayerSearchEnableOnlineFrequentsForAll then nil else "profile_info_boost"
        else
            if a1.enableOnlineFrequents then
                "profile_info_boost"
            else
                if not FFlagPlayerSearchEnableOnlineFrequentsForAll then nil else "profile_info_boost"
        v1 = usePaginatedProfileInsightsFetch(v2) or {}
    end

    local useMemo = React.useMemo
    local v3 = {a1.users}
    local u51 = useMemo(
        function() -- Line: 66; upvalues: Cryo (upval), u6 (val)
            return Cryo.List.map(
                u6,
                function(a1) -- Line: 67
                    return a1.id
                end
            )
        end,
        v3
    )
    local v4 = {u51}

    React.useEffect(
        function()
            -- Line: 72
            -- upvalues: FFlagUserSearchPresenceStoreMigration (upval), u2 (val), NetworkingPresence (upval), u51 (val)
            -- upvalues: FFlagSduiUserSearchTile (upval), FFlagPlayerSearchEnableOnlineFrequentsForAll (upval)
            -- upvalues: FFlagUserSearchClassmatesInsight (upval), u75 (upval), u85 (upval)
            -- upvalues: HydrateFollowingStatuses (upval), u67 (upval)
            if not FFlagUserSearchPresenceStoreMigration then
                u2(NetworkingPresence.GetPresencesFromUserIds.API(u51))
            end

            if not FFlagSduiUserSearchTile then
                u2(HydrateFollowingStatuses(u51))
            else
                local v1
                local v2 = {
                    rankingStrategy = if not FFlagPlayerSearchEnableOnlineFrequentsForAll then nil else "profile_info_boost",
                }
                v2.count = if not FFlagUserSearchClassmatesInsight then nil else if not v1 then nil else 3

                for i, j in u51 do
                    u75.GetIsFollowing(j)
                    u85.GetProfileInsight(j, v2)
                end
            end

            for k, n in u51 do
                u67.GetFriendshipStatus(n)
            end
        end,
        v4
    )

    return a1.renderComponent({mappedProfilesInsights = v1})
end