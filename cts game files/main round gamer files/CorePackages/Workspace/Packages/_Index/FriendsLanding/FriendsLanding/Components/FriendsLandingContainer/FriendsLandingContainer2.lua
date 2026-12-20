-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.FriendsLandingContainer.FriendsLandingContainer2
-- Decompile time: 6.70 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local Parent = FriendsLanding.Parent
local IXPServiceWrapper = require(Parent.IXPServiceWrapper).IXPServiceWrapper
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useGetFriendsCountByUserId = require(Parent.FriendsHydrationReact).useGetFriendsCountByUserId
local getRbxthumbWithTypeSizeAndOptions = dependencies.getRbxthumbWithTypeSizeAndOptions
local UserLibConstants = dependencies.UserLibConstants
local FriendsLandingPage = require(FriendsLanding.Components.FriendsLandingPage)
local FriendsLandingContext = require(FriendsLanding.FriendsLandingContext)
local PresenceType = dependencies.RoduxPresence.Enums.PresenceType
local PresenceType_2 = require(Parent.GraphQLServer).types.PresenceType
local FriendsCommon = require(Parent.FriendsCommon)
local useFriendsListOrderedByPresence = FriendsCommon.Hooks.useFriendsListOrderedByPresence
local useDecoratedTrustedConnections = FriendsCommon.Hooks.useDecoratedTrustedConnections
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local filterStates = require(FriendsLanding.Friends.filterStates)
local FFlagFriendsLandingLayerExposure = require(FriendsLanding.Flags.FFlagFriendsLandingLayerExposure)
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local FFlagConnectionManagementChips = require(Parent.SharedFlags).FFlagConnectionManagementChips
local FFlagFriendsPageUserListCtaEnabled = require(FriendsLanding.Flags.FFlagFriendsPageUserListCtaEnabled)
local EntityType = if not FFlagFriendsPageUserListCtaEnabled then
    nil
else
    require(Parent.UserList).Enums.EntityType
local FFlagFriendsDeepLinkScrollToCandidates = require(Parent.SharedFlags).FFlagFriendsDeepLinkScrollToCandidates
local u91 = game:DefineFastInt("FriendsLandingPageSize", 50)
local u92 = {skipFetch = true}
local u93 = {}
u93[PresenceType_2.Offline] = PresenceType.Offline
u93[PresenceType_2.Online] = PresenceType.Online
u93[PresenceType_2.InGame] = PresenceType.InGame
u93[PresenceType_2.InStudio] = PresenceType.InStudio

function FriendsLandingContainer(a1)
    -- Line: 50
    -- upvalues: React (val), IXPServiceWrapper (val), AppUserLayers (val), FFlagFriendsLandingLayerExposure (val)
    -- upvalues: useLocalUserId (val), useGetFriendsCountByUserId (val), u92 (val), useAppPolicy (val)
    -- upvalues: FriendsLandingContext (val), useFriendsListOrderedByPresence (val), u91 (val)
    -- upvalues: FFlagConnectionManagementChips (val), FFlagFriendsDeepLinkScrollToCandidates (val)
    -- upvalues: useDecoratedTrustedConnections (val), filterStates (val), Cryo (val), PresenceType_2 (val)
    -- upvalues: getRbxthumbWithTypeSizeAndOptions (val), UserLibConstants (val), u93 (val), PresenceType (val)
    -- upvalues: FFlagFriendsPageUserListCtaEnabled (val), EntityType (val), FriendsLandingPage (val)
    React.useEffect(
        function()
            -- Line: 51
            -- upvalues: IXPServiceWrapper (upval), AppUserLayers (upval), FFlagFriendsLandingLayerExposure (upval)
            IXPServiceWrapper:LogFlagLinkedUserLayerExposure(AppUserLayers.ConnectionsHubExposureLayer)

            if FFlagFriendsLandingLayerExposure then
                IXPServiceWrapper:LogFlagLinkedUserLayerExposure(AppUserLayers.SocialFriendsLandingLayer)
            end
        end,
        {}
    )

    local v1 = useLocalUserId()
    local v2 = useGetFriendsCountByUserId(if not v1 then nil else tostring(v1), u92) or 0
    local v3 = useAppPolicy(function(a1) -- Line: 64
        return a1.getShowDisplayName()
    end)
    local u25 = React.useContext(FriendsLandingContext.Context)
    local u30 = useFriendsListOrderedByPresence({userId = v1, pageSize = u91})
    local friends = nil
    local isLoading = false

    if FFlagConnectionManagementChips then
        if not FFlagFriendsDeepLinkScrollToCandidates then
            friends = useDecoratedTrustedConnections(u30.onlineFriends)
        else
            local v4 = useDecoratedTrustedConnections(u30.onlineFriends)
            friends = v4.friends
            isLoading = v4.isLoading
        end
    end

    local useMemo = React.useMemo
    local v5 = if not FFlagConnectionManagementChips then
        {u25.filter, u30.onlineFriends, u30.offlineFriends}
    else
        {u25.filter, u30.onlineFriends, u30.offlineFriends, friends}
    local u63 = useMemo(
        function()
            -- Line: 89
            -- upvalues: u30 (val), u25 (val), filterStates (upval), Cryo (upval)
            -- upvalues: FFlagConnectionManagementChips (upval), friends (ref), PresenceType_2 (upval)
            local v1 = {}

            if u30.onlineFriends and u30.offlineFriends then
                if u25.filter == filterStates.All then
                    return (Cryo.List.join(u30.onlineFriends, u30.offlineFriends))
                end

                if u25.filter == filterStates.Offline then
                    return u30.offlineFriends
                end

                if u25.filter == filterStates.Online then
                    return u30.onlineFriends
                end

                if FFlagConnectionManagementChips and u25.filter == filterStates.Trusted then
                    return friends or {}
                end

                local onlineFriends = u30.onlineFriends
                v1 = Cryo.List.filter(
                    onlineFriends,
                    function(a1) -- Line: 102; upvalues: PresenceType_2 (upval)
                        return a1.presence
                            and a1.presence.userPresenceType == PresenceType_2.InGame
                    end
                )
            end

            return v1
        end,
        v5
    )
    local v6 = {u63}
    local v7 = React.useMemo(
        function()
            -- Line: 115
            -- upvalues: Cryo (upval), u63 (val), getRbxthumbWithTypeSizeAndOptions (upval), UserLibConstants (upval)
            -- upvalues: u93 (upval), PresenceType (upval), FFlagFriendsPageUserListCtaEnabled (upval)
            -- upvalues: EntityType (upval)
            return Cryo.List.map(
                u63,
                function(a1, a2)
                    -- Line: 116
                    -- upvalues: getRbxthumbWithTypeSizeAndOptions (upval), UserLibConstants (upval), u93 (upval)
                    -- upvalues: PresenceType (upval), FFlagFriendsPageUserListCtaEnabled (upval), EntityType (upval)
                    local v1 = getRbxthumbWithTypeSizeAndOptions(a1.id, UserLibConstants.RbxthumbTypes.Avatar, 352)
                    local Offline = if not a1.presence then
                        PresenceType.Offline
                    else
                        u93[a1.presence.userPresenceType]
                    local v2 = {username = "", id = a1.id}
                    v2.type = if not FFlagFriendsPageUserListCtaEnabled then nil else EntityType.User
                    v2.thumbnail = v1
                    v2.userPresenceType = Offline
                    v2.universeId = a1.presence and a1.presence.universeId or nil
                    v2.lastLocation = if not a1.presence then nil else a1.presence.lastLocation

                    return v2
                end
            )
        end,
        v6
    )
    local createElement = React.createElement
    local v8 = {totalFriendCount = v2}
    v8.initialFriendsLoading = if not FFlagFriendsDeepLinkScrollToCandidates then
        nil
    else
        u30.isLoading or isLoading
    v8.friends = if not FFlagConnectionManagementChips then v7 else v7 or {}
    v8.fetchMoreFriends = if not u30 then
        nil
    else
        if u30.isEndOfList then nil else u30.fetchMoreFriends
    v8.refreshFriends = u30.refreshFriendsData
    v8.enableDisplayNamePolicy = v3
    v8.localUserId = v1

    return (createElement(FriendsLandingPage, v8))
end

return FriendsLandingContainer