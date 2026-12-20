-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCarousel.FriendsCarousel.Analytics.EventStreamActionList
-- Decompile time: 3.09 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local EventNames = require(script.Parent.EventNames)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local Enums = SocialLuaAnalytics.Analytics.Enums
local Contexts = Enums.Contexts
local EventTypes = Enums.EventTypes
local BtnValues = require(script.Parent.BtnValues)
local Constants = require(Parent_2.Common.Constants)
local formatFriendStatus = require(script.Parent.formatFriendStatus)
local getUniverseIdFromUser = require(script.Parent.getUniverseIdFromUser)
local formatRecommendationContextType = SocialLuaAnalytics.Analytics.Formatters.formatRecommendationContextType
local formatPresence = SocialLuaAnalytics.Analytics.Formatters.formatPresence
local getFIntShowFriendRecommendationsLimit = require(Parent_2.Flags.getFIntShowFriendRecommendationsLimit)

local function v1(a1) -- Line: 20
    return a1
end

local v2 = {}
v2[EventNames.CarouselLoadedWithUsers] = {
    context = Contexts.HomePage,
    eventType = EventTypes.FriendsCarouselLoaded,
    additionalInfo = {source = Constants.HomepageFriendsCarouselSourceName},
    formatRulesForAdditionalInfo = {
        friendCount = v1,
        recommendationCount = v1,
        recommendationLimit = getFIntShowFriendRecommendationsLimit,
        refreshCount = v1,
        experimentLayerStatus = v1,
        fetchedRecommendations = v1,
        recommendationSessionId = v1,
    },
}
v2[EventNames.UserSeen] = {
    context = Contexts.HomePage,
    eventType = EventTypes.UserSeen,
    additionalInfo = {source = Constants.HomepageFriendsCarouselSourceName},
    formatRulesForAdditionalInfo = {
        absolutePosition = v1,
        recommendationContextType = formatRecommendationContextType,
        friendStatus = formatFriendStatus,
        isRecommendation = v1,
        presence = formatPresence,
        recommendationRank = v1,
        userId = v1,
        universeId = getUniverseIdFromUser,
    },
}
v2[EventNames.UserPressed] = {
    context = Contexts.HomePage,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = BtnValues.OpenPeopleList, source = Constants.HomepageFriendsCarouselSourceName},
    formatRulesForAdditionalInfo = {
        absolutePosition = v1,
        recommendationContextType = formatRecommendationContextType,
        friendId = v1,
        friendStatus = formatFriendStatus,
        isRecommendation = v1,
        recommendationRank = v1,
        universeId = getUniverseIdFromUser,
        presence = formatPresence,
    },
}
v2[EventNames.RequestFriendship] = {
    context = Contexts.HomePage,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {
        btn = BtnValues.RequestFriendship,
        source = Constants.HomepageFriendsCarouselSourceName,
    },
    formatRulesForAdditionalInfo = {
        absolutePosition = v1,
        recommendationContextType = formatRecommendationContextType,
        recommendationRank = v1,
        requestedId = v1,
    },
}
v2[EventNames.RevokeFriendRequest] = {
    context = Contexts.HomePage,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {
        btn = BtnValues.RevokeFriendRequest,
        source = Constants.HomepageFriendsCarouselSourceName,
    },
    formatRulesForAdditionalInfo = {
        absolutePosition = v1,
        recommendationContextType = formatRecommendationContextType,
        recommendationRank = v1,
        requestedId = v1,
    },
}
v2[EventNames.ViewAllFriends] = {
    context = Contexts.HomePage,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = BtnValues.FriendsLanding, source = Constants.HomepageFriendsCarouselSourceName},
    formatRulesForAdditionalInfo = {
        friendCount = v1,
        recommendationLimit = getFIntShowFriendRecommendationsLimit,
        recommendationCount = v1,
    },
}
v2[EventNames.ViewAddFriends] = {
    context = Contexts.AddFriends,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {
        absolutePosition = 1,
        btn = BtnValues.AddFriendsButton,
        source = Constants.HomepageFriendsCarouselSourceName,
    },
    formatRulesForAdditionalInfo = {
        friendCount = v1,
        recommendationLimit = getFIntShowFriendRecommendationsLimit,
        recommendationCount = v1,
        requestCount = v1,
        showContactImporterModal = v1,
    },
}
v2[EventNames.CarouselLoadingTime] = {
    context = Contexts.HomePage,
    eventType = EventTypes.CarouselLoadingTime,
    additionalInfo = {source = Constants.HomepageFriendsCarouselSourceName},
    formatRulesForAdditionalInfo = {
        carouselFetchingStatus = v1,
        friendsFetchingStatus = v1,
        recommendationFetchingStatus = v1,
        loadingTime = v1,
        reachedThreshold = v1,
        loadingThreshold = v1,
        experimentLayerStatus = v1,
        isLegacyCarousel = v1,
    },
}
v2[EventNames.ContactImporterOnAddFriends] = {
    context = Contexts.HomePage,
    eventType = EventTypes.ContactImporterOnAddFriends,
    additionalInfo = {isLegacyAddFriends = false},
}
v2[EventNames.PaginatedFriendsCarouselLoadingTime] = {
    context = Contexts.HomePage,
    eventType = EventTypes.LoadingTime,
    formatRulesForAdditionalInfo = {
        status = v1,
        loadingTime = v1,
        loadingThreshold = v1,
        nextPage = v1,
        fetch = v1,
    },
    additionalInfo = {source = Constants.HomepageFriendsCarouselSourceName},
}
v2[EventNames.FriendsEndpointLoadingTime] = {
    context = Contexts.HomePage,
    eventType = EventTypes.LoadingTime,
    formatRulesForAdditionalInfo = {
        status = v1,
        loadingTime = v1,
        loadingThreshold = v1,
        nextPage = v1,
        fetch = v1,
    },
    additionalInfo = {source = Constants.HomepageFriendsCarouselSourceName},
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
    },
    additionalInfo = {source = Constants.HomepageFriendsCarouselSourceName},
}

return v2