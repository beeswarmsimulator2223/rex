-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Analytics.useUserSeenEvent
-- Decompile time: 7.43 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Constants = require(Parent_2.Common.Constants)
local dependencies = require(Parent_2.dependencies)
local llama = dependencies.llama
local React = dependencies.React
local useSelector = dependencies.Hooks.useSelector
local getDeepValue = dependencies.SocialLibraries.Dictionary.getDeepValue
local EventNames = require(script.Parent.EventNames)
local getFriendStatus = require(script.Parent.getFriendStatus)
local RecommendationContextType = dependencies.RoduxFriends.Enums.RecommendationContextType
local getFFlagPYMKAddFriendsEntry = dependencies.getFFlagPYMKAddFriendsEntry
local FFlagMigrateFriendshipStatusesPYMK = require(Parent_2.Flags.FFlagMigrateFriendshipStatusesPYMK)
local FFlagLuaAppEnableSduiHomePage = require(Parent.SharedFlags).FFlagLuaAppEnableSduiHomePage
local FFlagPYMKCarouselStableSelectors = require(Parent_2.Flags.FFlagPYMKCarouselStableSelectors)
local FFlagPymkCarouselExtendProps = require(Parent.SharedFlags).FFlagPymkCarouselExtendProps
local u50 = table.freeze({})
local u58 = if not FFlagMigrateFriendshipStatusesPYMK then
    nil
else
    require(Parent.DataHydration).Friends.FriendsStore.get()

local function getHydratedFriendshipStatus(a1) -- Line: 26; upvalues: u58 (val); types: a1: string
    local v1 = u58.GetFriendshipStatus(
        a1,
        {skipFetch = true}
    )

    if v1 then
        return (v1.data(false))
    end

    return nil
end

return function(a1)
    -- Line: 31
    -- upvalues: React (val), FFlagMigrateFriendshipStatusesPYMK (val), useSelector (val), getDeepValue (val)
    -- upvalues: Constants (val), FFlagPYMKCarouselStableSelectors (val), u50 (val), FFlagLuaAppEnableSduiHomePage (val)
    -- upvalues: getFFlagPYMKAddFriendsEntry (val), EventNames (val), RecommendationContextType (val)
    -- upvalues: getFriendStatus (val), u58 (val), FFlagPymkCarouselExtendProps (val), llama (val)
    -- types: a1: function
    local u4 = React.useRef({})
    local u10 = nil

    if not FFlagMigrateFriendshipStatusesPYMK then
        u10 = useSelector(function(a1)
            -- Line: 35
            -- upvalues: getDeepValue (upval), Constants (upval), FFlagPYMKCarouselStableSelectors (upval), u50 (upval)
            local v1 = getDeepValue(a1, string.format("%s.Friends.friendshipStatus", Constants.RODUX_KEY))

            if not v1 then
                if FFlagPYMKCarouselStableSelectors then
                    return u50
                end

                v1 = {}
            end

            return v1
        end)
    end

    local u20 = nil

    if not FFlagLuaAppEnableSduiHomePage then
        u20 = useSelector(function(a1) -- Line: 42; upvalues: getDeepValue (upval), Constants (upval)
            return getDeepValue(a1, string.format("%s.Friends.recommendations.hasIncomingFriendRequest", Constants.RODUX_KEY))
        end)
            or (if not FFlagPYMKCarouselStableSelectors then {} else u50)
    end

    local u23 = useSelector(function(a1)
        -- Line: 50
        -- upvalues: getDeepValue (upval), FFlagPYMKCarouselStableSelectors (upval), u50 (upval)
        local v1 = getDeepValue(a1, "PYMKCarousel.Presence.byUserId")

        if not v1 then
            if FFlagPYMKCarouselStableSelectors then
                return u50
            end

            v1 = {}
        end

        return v1
    end)

    return (React.useMemo(
        function()
            -- Line: 59
            -- upvalues: u4 (val), getFFlagPYMKAddFriendsEntry (upval), a1 (val), EventNames (upval)
            -- upvalues: RecommendationContextType (upval), getFriendStatus (upval)
            -- upvalues: FFlagMigrateFriendshipStatusesPYMK (upval), u58 (upval), u10 (ref)
            -- upvalues: FFlagPymkCarouselExtendProps (upval), FFlagLuaAppEnableSduiHomePage (upval), u20 (ref)
            -- upvalues: u23 (val), llama (upval)
            return {
                {
                    viewabilityConfig = {itemVisiblePercentThreshold = 50, waitForInteraction = false},
                    onViewableItemsChanged = function(a1_2)
                        -- Line: 66
                        -- upvalues: u4 (upval), getFFlagPYMKAddFriendsEntry (upval), a1 (upval), EventNames (upval)
                        -- upvalues: RecommendationContextType (upval), getFriendStatus (upval)
                        -- upvalues: FFlagMigrateFriendshipStatusesPYMK (upval), u58 (upval), u10 (upval)
                        -- upvalues: FFlagPymkCarouselExtendProps (upval), FFlagLuaAppEnableSduiHomePage (upval)
                        -- upvalues: u20 (upval), u23 (upval), llama (upval)
                        local UserSeen, current, item, v1, v2, v3, v4, v5, v6

                        for k, v in pairs(a1_2.changed) do
                            item = v.item
                            current = u4.current or {}
                            v5 = not current[item.id]

                            if getFFlagPYMKAddFriendsEntry() then
                                v5 = not current[item.id]
                                    and not item.isTooltip and not item.isButtonTile
                            end

                            if v5 then
                                v6 = a1
                                UserSeen = EventNames.UserSeen
                                v1 = {userId = item.id}
                                v1.contactId = if item.recommendationContextType
                                    ~= RecommendationContextType.Contacts then
                                    nil
                                else
                                    item.id
                                v2 = getFriendStatus

                                if not FFlagMigrateFriendshipStatusesPYMK then
                                    v3 = u10[item.id]
                                else
                                    v4 = u58.GetFriendshipStatus(
                                        item.id,
                                        {skipFetch = true}
                                    )
                                    v3 = if not v4 then nil else v4.data(false)
                                end

                                v1.friendStatus = v2(v3, if not FFlagPymkCarouselExtendProps then if not FFlagLuaAppEnableSduiHomePage then u20[item.id] else item.hasIncomingFriendRequest else if FFlagLuaAppEnableSduiHomePage then item.hasIncomingFriendRequest else if item.hasIncomingFriendRequest == nil then u20[item.id] else item.hasIncomingFriendRequest)
                                v1.recommendationContextType = item.recommendationContextType
                                v1.recommendationRank = item.recommendationRank
                                v1.absolutePosition = item.absolutePosition
                                v2 = u23[item.id] or {}
                                v1.presence = v2.userPresenceType

                                v6(UserSeen, v1)

                                u4.current = llama.Dictionary.join(
                                    u4.current,
                                    {[item.id] = true}
                                )
                            end
                        end
                    end,
                },
            }
        end,
        if not FFlagPYMKCarouselStableSelectors then {u23} else {u23, u10, u20, a1}
    ))
end