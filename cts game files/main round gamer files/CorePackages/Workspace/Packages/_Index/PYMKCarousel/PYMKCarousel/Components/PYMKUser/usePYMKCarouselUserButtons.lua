-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Components.PYMKUser.usePYMKCarouselUserButtons
-- Decompile time: 14.50 ms

local HttpService = game:GetService("HttpService")
local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local dependencies = require(Parent.dependencies)
local TextKeys = require(Parent.Common.TextKeys)
local FriendshipOriginSourceType = dependencies.NetworkingFriendsEnums.FriendshipOriginSourceType
local SocialCommon = require(Parent_2.SocialCommon)
local Images = dependencies.UIBlox.App.ImageSet.Images
local React = dependencies.React
local useDispatch = dependencies.Hooks.useDispatch
local useSelector = dependencies.Hooks.useSelector
local NetworkingFriends = dependencies.NetworkingFriends
local NetworkStatus = dependencies.RoduxNetworking.Enum.NetworkStatus
local RoduxFriends = dependencies.RoduxFriends
local RecommendationContextType = RoduxFriends.Enums.RecommendationContextType
local getDeepValue = dependencies.SocialLibraries.Dictionary.getDeepValue
local EventNames = (require(Parent.Analytics)).EventNames
local ContextualInfoTypes = SocialCommon.Enums.ContextualInfoTypes

require(Parent.Common.DirectRecommendationTypes)

local getFFlagPYMKDisableButtonsOnFetch = require(Parent.Flags.getFFlagPYMKDisableButtonsOnFetch)
local FFlagMigrateFriendshipStatusesPYMK = require(Parent.Flags.FFlagMigrateFriendshipStatusesPYMK)
local FFlagPYMKViewProfileAfterAccept = require(Parent.Flags.FFlagPYMKViewProfileAfterAccept)
local FFlagLuaAppEnableSduiHomePage = require(Parent_2.SharedFlags).FFlagLuaAppEnableSduiHomePage
local FFlagPymkCarouselExtendProps = require(Parent_2.SharedFlags).FFlagPymkCarouselExtendProps
local useGetFriendshipStatus = require(Parent_2.FriendsHydrationReact).useGetFriendshipStatus
local friendsStoreChallengeNetwork = require(Parent.friendsStoreChallengeNetwork)
local u84 = (require(Parent_2.DataHydration)).Friends.FriendsStore.get()
local FocusNavigationEventNameEnum = (require(Parent_2.FocusNavigationUtils)).FocusNavigationEventNameEnum

require(Parent_2.UserList)

local u92 = {skipFetch = true}
local u93 = {isContact = true}

local function v1(a1, a2, a3) -- Line: 68; upvalues: NetworkStatus (val); types: a3: string
    return (a2.getStatus(a1, a3)) == NetworkStatus.Fetching
end

return function(a1)
    -- Line: 72
    -- upvalues: useDispatch (val), useSelector (val), FFlagMigrateFriendshipStatusesPYMK (val)
    -- upvalues: useGetFriendshipStatus (val), u92 (val), RoduxFriends (val), FFlagLuaAppEnableSduiHomePage (val)
    -- upvalues: FFlagPymkCarouselExtendProps (val), getDeepValue (val), getFFlagPYMKDisableButtonsOnFetch (val)
    -- upvalues: NetworkingFriends (val), NetworkStatus (val), React (val), Images (val)
    -- upvalues: FFlagPYMKViewProfileAfterAccept (val), EventNames (val), u84 (val), TextKeys (val)
    -- upvalues: FocusNavigationEventNameEnum (val), HttpService (val), ContextualInfoTypes (val)
    -- upvalues: FriendshipOriginSourceType (val), u93 (val), friendsStoreChallengeNetwork (val)
    -- types: a1: table
    local recommendation, u52
    local u3 = tostring(a1.userId)
    local u5 = useDispatch()
    local u8 = useSelector(function(a1) -- Line: 76
        return (tostring(a1.LocalUserId))
    end)
    local u19 = if not FFlagMigrateFriendshipStatusesPYMK then
        useSelector(function(a1) -- Line: 83; upvalues: RoduxFriends (upval), u3 (val)
            return (RoduxFriends.Selectors.selectFriendshipStatusesByUserIds(a1)({u3}))[u3]
                or nil
        end)
    else
        useGetFriendshipStatus(u3, u92)

    if FFlagLuaAppEnableSduiHomePage then
        recommendation = a1.recommendation or {}
        u52 = a1.recommendation and a1.recommendation.hasIncomingFriendRequest == true
    elseif not FFlagPymkCarouselExtendProps then
        recommendation = useSelector(function(a1) -- Line: 113; upvalues: RoduxFriends (upval), u8 (val), u3 (val)
            return (RoduxFriends.Selectors.selectRecommendationsForUserId(a1)(u8))[u3] or {}
        end)
        u52 = useSelector(function(a1) -- Line: 118; upvalues: getDeepValue (upval), u3 (val)
            return getDeepValue(a1, string.format("PYMKCarousel.Friends.recommendations.hasIncomingFriendRequest.%s", u3))
                or false
        end)
    else
        recommendation = useSelector(function(a1) -- Line: 96; upvalues: RoduxFriends (upval), u8 (val), u3 (val)
            return (RoduxFriends.Selectors.selectRecommendationsForUserId(a1)(u8))[u3] or {}
        end)
        u52 = useSelector(function(a1) -- Line: 101; upvalues: getDeepValue (upval), u3 (val)
            return getDeepValue(a1, string.format("PYMKCarousel.Friends.recommendations.hasIncomingFriendRequest.%s", u3))
                or false
        end)

        if a1.recommendation then
            recommendation = a1.recommendation
            u52 = a1.recommendation.hasIncomingFriendRequest == true
        end
    end

    local u70 = if not getFFlagPYMKDisableButtonsOnFetch() then
        nil
    else
        useSelector(function(a1) -- Line: 127; upvalues: NetworkingFriends (upval), u3 (val), NetworkStatus (upval)
            return {
                RequestFriendshipFromUserId = (NetworkingFriends.RequestFriendshipFromUserId.getStatus(a1, u3))
                    == NetworkStatus.Fetching,
                AcceptFriendRequestFromUserId = (NetworkingFriends.AcceptFriendRequestFromUserId.getStatus(a1, u3))
                    == NetworkStatus.Fetching,
            }
        end)
    local useMemo = React.useMemo
    local v1 = {}
    local v2 = u19
    local v3 = u52
    local v4 = recommendation
    local userPresenceType = a1.userPresenceType
    local onViewProfile = if not FFlagPYMKViewProfileAfterAccept then nil else a1.onViewProfile
    v1[1] = v2
    v1[2] = u3
    v1[3] = v3
    v1[4] = v4
    v1[5] = u8
    v1[6] = u5
    v1[7] = userPresenceType
    v1[8] = onViewProfile
    local u126 = useMemo(
        function()
            -- Line: 144
            -- upvalues: u19 (ref), Images (upval), FFlagPYMKViewProfileAfterAccept (upval), a1 (val), u52 (ref)
            -- upvalues: FFlagMigrateFriendshipStatusesPYMK (upval), getFFlagPYMKDisableButtonsOnFetch (upval)
            -- upvalues: u70 (val), EventNames (upval), recommendation (ref), u3 (val), u84 (upval), u5 (val)
            -- upvalues: NetworkingFriends (upval), u8 (val), TextKeys (upval), FocusNavigationEventNameEnum (upval)
            -- upvalues: HttpService (upval), ContextualInfoTypes (upval), FriendshipOriginSourceType (upval)
            -- upvalues: u93 (upval), friendsStoreChallengeNetwork (upval)
            if u19 == Enum.FriendStatus.FriendRequestSent then
                return {
                    {
                        isSecondary = true,
                        isDisabled = true,
                        isLoading = false,
                        buttonType = "Pending",
                        icon = Images["icons/actions/friends/friendpending"],
                        onActivated = function() -- Line: 151
                        end,
                    },
                }
            end

            if FFlagPYMKViewProfileAfterAccept and u19 == Enum.FriendStatus.Friend then
                return {
                    {
                        isSecondary = false,
                        isDisabled = false,
                        isLoading = false,
                        buttonType = "View",
                        icon = Images["icons/menu/profile"],
                        onActivated = function() -- Line: 163; upvalues: a1 (upval)
                            if a1.onViewProfile then
                                a1.onViewProfile()
                            end
                        end,
                    },
                }
            end

            if u52 then
                return {
                    {
                        isSecondary = false,
                        buttonType = "Accept",
                        icon = Images["icons/actions/friends/friendAdd"],
                        isDisabled = if not getFFlagPYMKDisableButtonsOnFetch() then
                            false
                        else
                            if not u70 then false else u70.AcceptFriendRequestFromUserId,
                        onActivated = function()
                            -- Line: 184
                            -- upvalues: a1 (upval), EventNames (upval), recommendation (upval), u3 (upval)
                            -- upvalues: FFlagMigrateFriendshipStatusesPYMK (upval), u84 (upval), u5 (upval)
                            -- upvalues: NetworkingFriends (upval), u8 (upval), TextKeys (upval)
                            a1.fireAnalyticsEvent(
                                EventNames.AcceptFriendship,
                                {
                                    recommendationContextType = recommendation.contextType,
                                    requestedId = u3,
                                    recommendationRank = recommendation.rank,
                                    absolutePosition = a1.absolutePosition,
                                    presence = a1.userPresenceType,
                                }
                            )

                            local v1 = if not FFlagMigrateFriendshipStatusesPYMK then
                                u5(
                                    NetworkingFriends.AcceptFriendRequestFromUserId.API({currentUserId = u8, targetUserId = u3})
                                )
                            else
                                u84.AcceptFriendRequest(u3)
                            ;(v1:andThen(function() -- Line: 199; upvalues: a1 (upval), TextKeys (upval)
                                a1.showToast(TextKeys.ConnectionAddedToast)
                            end)):catch(function() -- Line: 202; upvalues: a1 (upval), TextKeys (upval)
                                a1.showToast(TextKeys.SomethingIsWrongToast)
                            end)
                        end,
                        isLoading = if not u70 then false else u70.AcceptFriendRequestFromUserId,
                        focusEvent = FocusNavigationEventNameEnum.HoldToAcceptFriendRequest,
                    },
                }
            end

            if FFlagMigrateFriendshipStatusesPYMK and u19 == Enum.FriendStatus.FriendRequestReceived then
                return {
                    {
                        isSecondary = false,
                        buttonType = "Accept",
                        icon = Images["icons/actions/friends/friendAdd"],
                        isDisabled = if not getFFlagPYMKDisableButtonsOnFetch() then
                            false
                        else
                            if not u70 then false else u70.AcceptFriendRequestFromUserId,
                        onActivated = function()
                            -- Line: 184
                            -- upvalues: a1 (upval), EventNames (upval), recommendation (upval), u3 (upval)
                            -- upvalues: FFlagMigrateFriendshipStatusesPYMK (upval), u84 (upval), u5 (upval)
                            -- upvalues: NetworkingFriends (upval), u8 (upval), TextKeys (upval)
                            a1.fireAnalyticsEvent(
                                EventNames.AcceptFriendship,
                                {
                                    recommendationContextType = recommendation.contextType,
                                    requestedId = u3,
                                    recommendationRank = recommendation.rank,
                                    absolutePosition = a1.absolutePosition,
                                    presence = a1.userPresenceType,
                                }
                            )

                            local v1 = if not FFlagMigrateFriendshipStatusesPYMK then
                                u5(
                                    NetworkingFriends.AcceptFriendRequestFromUserId.API({currentUserId = u8, targetUserId = u3})
                                )
                            else
                                u84.AcceptFriendRequest(u3)
                            ;(v1:andThen(function() -- Line: 199; upvalues: a1 (upval), TextKeys (upval)
                                a1.showToast(TextKeys.ConnectionAddedToast)
                            end)):catch(function() -- Line: 202; upvalues: a1 (upval), TextKeys (upval)
                                a1.showToast(TextKeys.SomethingIsWrongToast)
                            end)
                        end,
                        isLoading = if not u70 then false else u70.AcceptFriendRequestFromUserId,
                        focusEvent = FocusNavigationEventNameEnum.HoldToAcceptFriendRequest,
                    },
                }
            end

            if u19 and u19 ~= Enum.FriendStatus.NotFriend then
                return {}
            end

            return {
                {
                    isSecondary = false,
                    buttonType = "Add",
                    icon = Images["icons/actions/friends/friendAdd"],
                    isDisabled = if not getFFlagPYMKDisableButtonsOnFetch() then
                        false
                    else
                        if not u70 then false else u70.RequestFriendshipFromUserId,
                    onActivated = function()
                        -- Line: 219
                        -- upvalues: a1 (upval), EventNames (upval), recommendation (upval), u3 (upval)
                        -- upvalues: HttpService (upval), FFlagMigrateFriendshipStatusesPYMK (upval)
                        -- upvalues: NetworkingFriends (upval), u8 (upval), ContextualInfoTypes (upval)
                        -- upvalues: FriendshipOriginSourceType (upval), u5 (upval), u84 (upval), u93 (upval)
                        -- upvalues: friendsStoreChallengeNetwork (upval), TextKeys (upval)
                        a1.fireAnalyticsEvent(
                            EventNames.RequestFriendship,
                            {
                                recommendationContextType = recommendation.contextType,
                                requestedId = u3,
                                contactId = a1.contactId,
                                recommendationRank = recommendation.rank,
                                absolutePosition = a1.absolutePosition,
                                positionInRow = a1.absolutePosition,
                                presence = a1.userPresenceType,
                                interactionUuid = HttpService:GenerateGUID(false),
                            }
                        )

                        local v1 = if FFlagMigrateFriendshipStatusesPYMK then
                            nil
                        else
                            if not a1.contactId then
                                NetworkingFriends.RequestFriendshipFromUserId.API({
                                    currentUserId = u8,
                                    targetUserId = u3,
                                    friendshipOriginSourceType = FriendshipOriginSourceType.FriendRecommendations.rawValue(),
                                })
                            else
                                NetworkingFriends.RequestFriendshipFromContactId.API({
                                    currentUserId = u8,
                                    targetUserId = u3,
                                    contactId = a1.contactId,
                                    contextType = ContextualInfoTypes.Contacts,
                                    friendshipOriginSourceType = FriendshipOriginSourceType.FriendRecommendations.rawValue(),
                                })
                        ;((if FFlagMigrateFriendshipStatusesPYMK then if not a1.contactId then u84.RequestFriendship(u3, FriendshipOriginSourceType.FriendRecommendations.rawValue(), nil, friendsStoreChallengeNetwork) else u84.RequestFriendship(a1.contactId, FriendshipOriginSourceType.FriendRecommendations.rawValue(), u93, friendsStoreChallengeNetwork) else u5(v1)):andThen(function()
                            -- Line: 260
                            -- upvalues: a1 (upval), TextKeys (upval)
                            a1.showToast(TextKeys.ConnectionRequestSentToast)
                        end)):catch(function() -- Line: 263; upvalues: a1 (upval), TextKeys (upval)
                            a1.showToast(TextKeys.SomethingIsWrongToast)
                        end)
                    end,
                    isLoading = if not u70 then false else u70.RequestFriendshipFromUserId,
                    focusEvent = FocusNavigationEventNameEnum.HoldToAddFriend,
                },
            }
        end,
        v1
    )

    return (React.useCallback(
        function() -- Line: 288; upvalues: u126 (val)
            return u126
        end,
        {u126}
    ))
end