-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Analytics.EventStreamActionList
-- Decompile time: 6.72 ms

local Parent = script.Parent.Parent
local dependencies = require(Parent.dependencies)
local Parent_2 = Parent.Parent
local EventNames = require(script.Parent.EventNames)
local SocialLuaAnalytics = require(Parent_2.SocialLuaAnalytics)
local SharedFlags = require(Parent_2.SharedFlags)
local Enums = SocialLuaAnalytics.Analytics.Enums
local Contexts = Enums.Contexts
local EventTypes = Enums.EventTypes
local BtnValues = require(script.Parent.BtnValues)
local Constants = require(Parent.Common.Constants)
local formatRecommendationContextType = SocialLuaAnalytics.Analytics.Formatters.formatRecommendationContextType
local getFFlagPYMKAddFriendsEntry = dependencies.getFFlagPYMKAddFriendsEntry
local FFlagLuaAppPYMKSendUserSeenCollection = SharedFlags.FFlagLuaAppPYMKSendUserSeenCollection
local FFlagLuaAppUserSeenCollectionUnifiedFields = SharedFlags.FFlagLuaAppUserSeenCollectionUnifiedFields
local FFlagPymkCarouselExtendProps = SharedFlags.FFlagPymkCarouselExtendProps

local function v1(a1) -- Line: 21
    return a1
end

local function v2(a1) -- Line: 25
    if a1 then
        return (tostring(a1))
    end

    return nil
end

local v3 = {}
local CarouselLoadedWithUsers = EventNames.CarouselLoadedWithUsers
v3[CarouselLoadedWithUsers] = {
    context = Contexts.HomePage,
    eventType = EventTypes.FriendsCarouselLoaded,
    additionalInfo = {
        source = if not FFlagPymkCarouselExtendProps then Constants.HomepagePYMKCarouselSourceName else nil,
    },
    formatRulesForAdditionalInfo = {recommendationCount = v1, refreshCount = v1},
}
local PYMKCarouselLoadingTime = EventNames.PYMKCarouselLoadingTime
v3[PYMKCarouselLoadingTime] = {
    context = Contexts.HomePage,
    eventType = EventTypes.LoadingTime,
    additionalInfo = {
        source = if not FFlagPymkCarouselExtendProps then Constants.HomepagePYMKCarouselSourceName else nil,
    },
    formatRulesForAdditionalInfo = {loadingTime = v1},
}
local UserSeen = EventNames.UserSeen
v3[UserSeen] = {
    context = Contexts.HomePage,
    eventType = EventTypes.UserSeen,
    additionalInfo = {
        isRecommendation = true,
        source = if not FFlagPymkCarouselExtendProps then Constants.HomepagePYMKCarouselSourceName else nil,
    },
    formatRulesForAdditionalInfo = {
        absolutePosition = v1,
        recommendationContextType = formatRecommendationContextType,
        friendStatus = v1,
        recommendationRank = v1,
        userId = v1,
        contactId = v1,
        presence = v2,
    },
}
local UserPressed = EventNames.UserPressed
v3[UserPressed] = {
    context = Contexts.HomePage,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {
        isRecommendation = true,
        contentType = "User",
        actionType = "OpenProfile",
        source = if not FFlagPymkCarouselExtendProps then Constants.HomepagePYMKCarouselSourceName else nil,
        btn = BtnValues.OpenPeopleList,
    },
    formatRulesForAdditionalInfo = {
        absolutePosition = v1,
        positionInRow = v1,
        recommendationContextType = formatRecommendationContextType,
        recommendationId = v1,
        friendStatus = v1,
        recommendationRank = v1,
        contactId = v1,
        presence = v2,
        interactionUuid = v1,
    },
}
local RequestFriendship = EventNames.RequestFriendship
v3[RequestFriendship] = {
    context = Contexts.HomePage,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {
        contentType = "User",
        actionType = "RequestFriendship",
        btn = BtnValues.RequestFriendship,
        source = if not FFlagPymkCarouselExtendProps then Constants.HomepagePYMKCarouselSourceName else nil,
    },
    formatRulesForAdditionalInfo = {
        absolutePosition = v1,
        positionInRow = v1,
        recommendationContextType = formatRecommendationContextType,
        recommendationRank = v1,
        requestedId = v1,
        contactId = v1,
        presence = v2,
        interactionUuid = v1,
    },
}
local AcceptFriendship = EventNames.AcceptFriendship
v3[AcceptFriendship] = {
    context = Contexts.HomePage,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {
        btn = BtnValues.AcceptFriendship,
        source = if not FFlagPymkCarouselExtendProps then Constants.HomepagePYMKCarouselSourceName else nil,
    },
    formatRulesForAdditionalInfo = {
        absolutePosition = v1,
        recommendationContextType = formatRecommendationContextType,
        recommendationRank = v1,
        requestedId = v1,
        presence = v2,
    },
}
local PYMKUserPresenceLoad = EventNames.PYMKUserPresenceLoad
local v4 = {
    context = Contexts.HomePage,
    eventType = EventTypes.LoadingTime,
    additionalInfo = {source = "HomepagePYMKUserPresence"},
    formatRulesForAdditionalInfo = {loadingTime = v1},
}
v3[PYMKUserPresenceLoad] = v4
local UserSeenCollection = EventNames.UserSeenCollection

if not FFlagLuaAppPYMKSendUserSeenCollection then
    v4 = nil
else
    v4 = {context = Contexts.HomePage, eventType = EventTypes.UserSeenCollection}
    v4.additionalInfo = {
        source = if not FFlagPymkCarouselExtendProps then Constants.HomepagePYMKCarouselSourceName else nil,
    }
    v4.formatRulesForAdditionalInfo = {
        userId = v1,
        absolutePosition = v1,
        presence = v1,
        recommendationRank = v1,
        friendStatus = v1,
        recommendationContextType = v1,
        isRecommendation = v1,
        universeId = v1,
        tileCount = v1,
        sessionEventCount = v1,
        contentType = if not FFlagLuaAppUserSeenCollectionUnifiedFields then nil else v1,
        interactionUuid = if not FFlagLuaAppUserSeenCollectionUnifiedFields then nil else v1,
        collectionId = if not FFlagLuaAppUserSeenCollectionUnifiedFields then nil else v1,
        collectionPosition = if not FFlagLuaAppUserSeenCollectionUnifiedFields then nil else v1,
        positionsInRow = if not FFlagLuaAppUserSeenCollectionUnifiedFields then nil else v1,
        rowNumbers = if not FFlagLuaAppUserSeenCollectionUnifiedFields then nil else v1,
        feedRowNumbers = if not FFlagLuaAppUserSeenCollectionUnifiedFields then nil else v1,
        totalNumberOfItems = if not FFlagLuaAppUserSeenCollectionUnifiedFields then nil else v1,
    }
end

v3[UserSeenCollection] = v4

if getFFlagPYMKAddFriendsEntry() then
    local v5 = {
        context = Contexts.HomePage,
        eventType = EventTypes.ButtonClick,
        additionalInfo = {
            source = if not FFlagPymkCarouselExtendProps then Constants.HomepagePYMKCarouselSourceName else nil,
        },
        formatRulesForAdditionalInfo = {btn = v1},
    }
    v3[EventNames.CarouselGenericTileClicked] = v5
end

return v3