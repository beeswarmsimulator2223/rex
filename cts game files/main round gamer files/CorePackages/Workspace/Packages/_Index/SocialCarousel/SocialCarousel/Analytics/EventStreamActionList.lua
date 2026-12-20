-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Analytics.EventStreamActionList
-- Decompile time: 4.78 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local SharedFlags = require(Parent.SharedFlags)
local formatRecommendationContextType = SocialLuaAnalytics.Analytics.Formatters.formatRecommendationContextType
local Enums = SocialLuaAnalytics.Analytics.Enums
local Contexts = Enums.Contexts
local EventTypes = Enums.EventTypes
local EventNames = require(script.Parent.EventNames)
local Constants = require(SocialCarousel.Common.Constants)
local FIntSocialCarouselShowRecsLimit = require(SocialCarousel.Flags).FIntSocialCarouselShowRecsLimit
local FFlagSocialCarouselShareQREnabled = SharedFlags.FFlagSocialCarouselShareQREnabled
local FFlagLuaAppUserSeenCollectionUnifiedFields = SharedFlags.FFlagLuaAppUserSeenCollectionUnifiedFields
local FFlagSocialCarouselLogNewFriendRequestsBadge = require(SocialCarousel.Flags.FFlagSocialCarouselLogNewFriendRequestsBadge)
local FFlagSocialCarouselInGamePlayIcon = SharedFlags.FFlagSocialCarouselInGamePlayIcon

local function v1(a1) -- Line: 20
    return a1
end

local v2 = {}
local UserPressed = EventNames.UserPressed
v2[UserPressed] = {
    context = Contexts.HomePage,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {
        btn = Constants.ANALYTICS.BTN_VALUES.OPEN_PEOPLE_LIST,
        contentType = Constants.ANALYTICS.CONTENT_TYPE,
        actionType = Constants.ANALYTICS.ACTION_TYPES.OPEN_PROFILE,
    },
    formatRulesForAdditionalInfo = {
        absolutePosition = v1,
        positionInRow = v1,
        recommendationContextType = formatRecommendationContextType,
        friendId = v1,
        friendStatus = v1,
        isRecommendation = v1,
        recommendationRank = v1,
        universeId = v1,
        presence = v1,
        source = v1,
        interactionUuid = v1,
        tileClickTarget = if not FFlagSocialCarouselInGamePlayIcon then nil else v1,
    },
}
v2[EventNames.UserSeen] = {
    context = Contexts.HomePage,
    eventType = EventTypes.UserSeen,
    formatRulesForAdditionalInfo = {
        userId = v1,
        presence = v1,
        absolutePosition = v1,
        recommendationRank = v1,
        friendStatus = v1,
        recommendationContextType = formatRecommendationContextType,
        isRecommendation = v1,
        source = v1,
        universeId = v1,
    },
}
local ViewAddFriends = EventNames.ViewAddFriends
local v3 = {
    context = Contexts.AddFriends,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {
        btn = Constants.ANALYTICS.BTN_VALUES.ADD_FRIENDS,
        absolutePosition = v1,
        positionInRow = v1,
        contentType = Constants.ANALYTICS.CONTENT_TYPE,
        actionType = Constants.ANALYTICS.ACTION_TYPES.OPEN_ADD_FRIENDS,
    },
    formatRulesForAdditionalInfo = {
        friendCount = v1,
        recommendationLimit = FIntSocialCarouselShowRecsLimit,
        recommendationCount = v1,
        requestCount = v1,
        source = v1,
        interactionUuid = v1,
    },
}
v2[ViewAddFriends] = v3
local AddFriendsTileSeen = EventNames.AddFriendsTileSeen

if not FFlagSocialCarouselLogNewFriendRequestsBadge then
    v3 = nil
else
    v3 = {context = Contexts.HomePage, eventType = EventTypes.AddFriendsTileSeen}
    v3.formatRulesForAdditionalInfo = {
        newRequestCount = v1,
        previousCount = v1,
        trigger = v1,
        badgeEnabled = v1,
        badgeShown = v1,
        badgeCapped = v1,
        absolutePosition = v1,
        source = v1,
    }
end

v2[AddFriendsTileSeen] = v3
v2[EventNames.ViewAllFriends] = {
    context = Contexts.HomePage,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = Constants.ANALYTICS.BTN_VALUES.VIEW_ALL_FRIENDS},
    formatRulesForAdditionalInfo = {
        friendCount = v1,
        recommendationLimit = FIntSocialCarouselShowRecsLimit,
        recommendationCount = v1,
        source = v1,
    },
}
v2[EventNames.FriendsCarouselUILoadingTime] = {
    context = Contexts.HomePage,
    eventType = EventTypes.LoadingTime,
    formatRulesForAdditionalInfo = {
        status = v1,
        fetch = v1,
        loadingTime = v1,
        loadingThreshold = v1,
        nextPage = v1,
        source = v1,
    },
    additionalInfo = {},
}
local StartSquadPressed = EventNames.StartSquadPressed
v3 = {
    context = Contexts.HomePage,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = Constants.ANALYTICS.BTN_VALUES.START_SQUAD},
    formatRulesForAdditionalInfo = {absolutePosition = v1, source = v1},
}
v2[StartSquadPressed] = v3
local ShareQRPressed = EventNames.ShareQRPressed

if not FFlagSocialCarouselShareQREnabled then
    v3 = nil
else
    v3 = {context = Contexts.HomePage, eventType = EventTypes.ButtonClick}
    v3.additionalInfo = {btn = Constants.ANALYTICS.BTN_VALUES.SHARE_QR}
    v3.formatRulesForAdditionalInfo = {absolutePosition = v1, source = v1}
end

v2[ShareQRPressed] = v3
local TilesSeenCollection = EventNames.TilesSeenCollection
v2[TilesSeenCollection] = {
    context = Contexts.HomePage,
    eventType = EventTypes.UserSeenCollection,
    formatRulesForAdditionalInfo = {
        userId = v1,
        absolutePosition = v1,
        presence = v1,
        recommendationRank = v1,
        friendStatus = v1,
        recommendationContextType = v1,
        isRecommendation = v1,
        universeId = v1,
        tileCount = v1,
        source = v1,
        sessionEventCount = v1,
        contentType = if not FFlagLuaAppUserSeenCollectionUnifiedFields then nil else v1,
        interactionUuid = if not FFlagLuaAppUserSeenCollectionUnifiedFields then nil else v1,
        collectionId = if not FFlagLuaAppUserSeenCollectionUnifiedFields then nil else v1,
        collectionPosition = if not FFlagLuaAppUserSeenCollectionUnifiedFields then nil else v1,
        positionsInRow = if not FFlagLuaAppUserSeenCollectionUnifiedFields then nil else v1,
        rowNumbers = if not FFlagLuaAppUserSeenCollectionUnifiedFields then nil else v1,
        feedRowNumbers = if not FFlagLuaAppUserSeenCollectionUnifiedFields then nil else v1,
        totalNumberOfItems = if not FFlagLuaAppUserSeenCollectionUnifiedFields then nil else v1,
    },
}

return v2