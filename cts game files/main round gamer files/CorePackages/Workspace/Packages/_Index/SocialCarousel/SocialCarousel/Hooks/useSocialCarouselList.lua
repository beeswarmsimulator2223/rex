-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Hooks.useSocialCarouselList
-- Decompile time: 13.36 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local FriendsCommon = require(Parent.FriendsCommon)
local GameJoinCard = require(Parent.GameJoinCard)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local Responsive = require(Parent.Responsive)
local tutils = require(Parent.tutils)
local useFriendsListOrderedByPresence = FriendsCommon.Hooks.useFriendsListOrderedByPresence
local usePrefetchInGameFriendsMedia = GameJoinCard.usePrefetchInGameFriendsMedia
local useGetFriendRequests = require(SocialCarousel.Hooks.useGetFriendRequests)
local useGetRecommendations = require(SocialCarousel.Hooks.useGetRecommendations)
local getDeepValue = require(SocialCarousel.Utils.getDeepValue)
local Enums = require(SocialCarousel.Common.Enums)
local Constants = require(SocialCarousel.Common.Constants)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local usePreferredInput = Responsive.usePreferredInput
local useIsSpatial = Responsive.useIsSpatial
local useGetFriendsCountByUserId = require(Parent.FriendsHydrationReact).useGetFriendsCountByUserId
local useSignalState = require(Parent.SignalsReact).useSignalState
local FriendsRequestsStore = require(Parent.DataHydration.FriendsRequests).FriendsRequestsStore
local FIntSocialCarouselShowRecsLimit = require(SocialCarousel.Flags).FIntSocialCarouselShowRecsLimit
local FFlagSocialCarouselShowLoadingSkeleton = require(SocialCarousel.Flags.FFlagSocialCarouselShowLoadingSkeleton)
local SharedFlags = require(Parent.SharedFlags)
local FFlagShowRequestsInCarouselForAllUsers = SharedFlags.FFlagShowRequestsInCarouselForAllUsers
local FFlagSocialCarouselShareQREnabled = SharedFlags.FFlagSocialCarouselShareQREnabled
local FIntFriendsCarouselInitialFetchSize = SharedFlags.FIntFriendsCarouselInitialFetchSize
local u91 = game:DefineFastFlag("PrefetchFriendGameMedia", false)
local FFlagSocialCarouselStableSelectors = require(SocialCarousel.Flags.FFlagSocialCarouselStableSelectors)
local FFlagSocialCarouselFriendRequestCountSignals = require(SocialCarousel.Flags.FFlagSocialCarouselFriendRequestCountSignals)
local Tile = Enums.Tile
local TileGroup = Enums.TileGroup
local u102 = {}
local v1 = {tileGroup = TileGroup.AddFriends}
local v2 = {tileGroup = TileGroup.FriendsListWithRecommendations}
u102[1] = v1
u102[2] = v2

if FFlagShowRequestsInCarouselForAllUsers then
    table.insert(
        u102,
        {tileGroup = TileGroup.FriendRequests}
    )
end

local u112 = {skipFetch = true}

return function(a1, a2)
    -- Line: 60
    -- upvalues: u102 (val), useLocalUserId (val), useGetRecommendations (val), useFriendsListOrderedByPresence (val)
    -- upvalues: FIntFriendsCarouselInitialFetchSize (val), u91 (val), usePrefetchInGameFriendsMedia (val)
    -- upvalues: usePreferredInput (val), Responsive (val), FFlagSocialCarouselShareQREnabled (val), useIsSpatial (val)
    -- upvalues: FFlagSocialCarouselFriendRequestCountSignals (val), React (val), FriendsRequestsStore (val)
    -- upvalues: useSignalState (val), useSelector (val), getDeepValue (val), Constants (val)
    -- upvalues: FFlagSocialCarouselStableSelectors (val), tutils (val), useGetFriendsCountByUserId (val), u112 (val)
    -- upvalues: FFlagShowRequestsInCarouselForAllUsers (val), TileGroup (val), useGetFriendRequests (val)
    -- upvalues: FIntSocialCarouselShowRecsLimit (val), Tile (val), Cryo (val)
    -- upvalues: FFlagSocialCarouselShowLoadingSkeleton (val)
    -- types: a1: string?
    local friendRequestCount, v1
    local u3 = a2

    if not u3 then
        u3 = u102
    end

    local v2 = useLocalUserId()
    local u8 = useGetRecommendations(v2)
    local u12 = useFriendsListOrderedByPresence({userId = v2, pageSize = FIntFriendsCarouselInitialFetchSize})

    if u91 then
        usePrefetchInGameFriendsMedia(u12.onlineFriends)
    end

    local v3 = usePreferredInput() == Responsive.Input.Directional
    local v4 = if not FFlagSocialCarouselShareQREnabled then false else useIsSpatial()

    if not FFlagSocialCarouselFriendRequestCountSignals then
        local shallowEqual = if not FFlagSocialCarouselStableSelectors then nil else tutils.shallowEqual
        friendRequestCount = useSelector(
            function(a1_2) -- Line: 82; upvalues: getDeepValue (upval), a1 (val), Constants (upval)
                local v1 = {}
                local v2 = getDeepValue
                local format = string.format
                v1.friendRequestCount = v2(a1_2, format("%s.Friends.requests.receivedCount", a1 or Constants.RODUX_KEY))
                    or 0

                return v1
            end,
            shallowEqual
        ).friendRequestCount
    else
        friendRequestCount = useSignalState(
            (React.useMemo(
                function() -- Line: 77; upvalues: FriendsRequestsStore (upval)
                    return FriendsRequestsStore.get().getFriendsRequestCount()
                end,
                {}
            )).data
        )
            or 0
    end

    local v5 = useGetFriendsCountByUserId(tostring(v2 or ""), u112) or 0
    local v6 = false

    if FFlagShowRequestsInCarouselForAllUsers then
        local v7 = {u3}
        v6 = React.useMemo(
            function() -- Line: 98; upvalues: u3 (val), TileGroup (upval)
                for i, j in u3 do
                    if j.tileGroup == TileGroup.FriendRequests then
                        return true
                    end
                end

                return false
            end,
            v7
        )
    end

    local u93 = if not FFlagShowRequestsInCarouselForAllUsers then
        nil
    else
        useGetFriendRequests(v6 and v5 < FIntFriendsCarouselInitialFetchSize)
    local u106 = v3

    if u106 then
        u106 = v5 <= FIntSocialCarouselShowRecsLimit
    end

    local u174 = u93
    local v8 = if not FFlagShowRequestsInCarouselForAllUsers then nil else v5

    if FFlagShowRequestsInCarouselForAllUsers then
        local v9 = if not u106 then 0 else #u8
        v1 = math.max(v5, #u12.onlineFriends + #u12.offlineFriends)
        v8 = v1
        local u158 = math.max(FIntFriendsCarouselInitialFetchSize - v1 - v9, 0)
        local useMemo_3 = React.useMemo
        local v10 = {u12.onlineFriends, u12.offlineFriends, u8, u93, u106, u158}
        u174 = useMemo_3(
            function() -- Line: 126; upvalues: u93 (val), u12 (val), u106 (val), u8 (val), u158 (val)
                if #u93 == 0 then
                    return u93
                end

                local v1 = {}

                for i, j in u12.onlineFriends do
                    v1[(tostring(j.id))] = true
                end

                for k, n in u12.offlineFriends do
                    v1[(tostring(n.id))] = true
                end

                if u106 then
                    for m, i5 in u8 do
                        v1[(tostring(i5.id))] = true
                    end
                end

                local v2 = {}

                for i6, i7 in u93 do
                    if u158 <= #v2 then
                        break
                    end

                    if not v1[tostring(i7.id)] then
                        table.insert(v2, i7)
                    end
                end

                return v2
            end,
            v10
        )
    end

    local u226 = false

    if v5 == 0 then
        u226 = not v3
    end

    local u237 = FFlagSocialCarouselShareQREnabled

    if u237 then
        u237 = false

        if v5 == 0 then
            u237 = not v3

            if u237 then
                u237 = not v4
            end
        end
    end

    if FFlagShowRequestsInCarouselForAllUsers then
        v1 = v8 == 0
        local v11 = #u174 > 0
        u226 = u226 and v1 and not v11
        u237 = u237 and v1 and not v11
    end

    local useMemo_4 = React.useMemo
    local v12 = {}
    local onlineFriends = u12.onlineFriends
    local offlineFriends = u12.offlineFriends
    local v13 = u226
    v12[1] = onlineFriends
    v12[2] = offlineFriends
    v12[3] = u8
    v12[4] = if not FFlagShowRequestsInCarouselForAllUsers then nil else u174
    v12[5] = u106
    v12[6] = v13
    v12[7] = if not FFlagSocialCarouselShareQREnabled then nil else u237
    local u304 = useMemo_4(
        function()
            -- Line: 177
            -- upvalues: TileGroup (upval), u12 (val), Tile (upval), u106 (val), u8 (val), u237 (ref), u226 (ref)
            -- upvalues: FFlagShowRequestsInCarouselForAllUsers (upval), u174 (ref)
            local v1 = {}
            v1[TileGroup.FriendsList] = {
                {tiles = u12.onlineFriends, tileType = Tile.Friend},
                {tiles = u12.offlineFriends, tileType = Tile.Friend},
            }
            local FriendsListWithRecommendations = TileGroup.FriendsListWithRecommendations
            v1[FriendsListWithRecommendations] = {
                {tiles = u12.onlineFriends, tileType = Tile.Friend},
                if not u106 then nil else {tiles = u8, tileType = Tile.Recommendation},
                {tiles = u12.offlineFriends, tileType = Tile.Friend},
            }
            local AddFriends = TileGroup.AddFriends
            v1[AddFriends] = {
                {tileType = Tile.AddFriends},
                if not u237 then nil else {tileType = Tile.ShareQR},
                if not u226 then nil else {tileType = Tile.FriendsHint},
            }
            v1[TileGroup.StartSquad] = {{tileType = Tile.StartSquad}}

            if FFlagShowRequestsInCarouselForAllUsers then
                v1[TileGroup.FriendRequests] = {{tiles = u174, tileType = Tile.FriendRequest}}
            end

            return v1
        end,
        v12
    )
    local v14 = {u304, u3}

    return {
        tiles = React.useMemo(
            function() -- Line: 217; upvalues: u3 (val), u304 (val), Cryo (upval)
                local join, v1, v2, v3, v4
                local v5 = {}
                local v6 = nil
                local v7 = nil

                for i, j in u3, v6, v7 do
                    v2 = u304[j.tileGroup]
                    v3 = nil
                    v4 = nil

                    for k, n in v2, v3, v4 do
                        if n then
                            if not n.tiles then
                                table.insert(
                                    v5,
                                    {tileType = n.tileType, onActivated = j.onActivated}
                                )
                            else
                                for m, i5 in n.tiles do
                                    join = Cryo.Dictionary.join
                                    v1 = {tileType = n.tileType, onActivated = j.onActivated}

                                    table.insert(v5, (join(i5, v1)))
                                end
                            end
                        end
                    end
                end

                return v5
            end,
            v14
        ),
        friendCount = v5,
        friendRequestCount = friendRequestCount,
        friendRequests = if not FFlagShowRequestsInCarouselForAllUsers then nil else u174,
        recommendationCount = #u8,
        refreshFriendsList = u12.refreshFriendsData,
        isLoading = FFlagSocialCarouselShowLoadingSkeleton and u12.isLoading,
    }
end