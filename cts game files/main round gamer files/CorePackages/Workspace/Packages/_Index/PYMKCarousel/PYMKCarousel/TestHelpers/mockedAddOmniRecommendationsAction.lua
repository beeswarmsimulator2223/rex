-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.TestHelpers.mockedAddOmniRecommendationsAction
-- Decompile time: 2.64 ms

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local RecommendationContextType = require(PYMKCarousel.dependencies).RoduxFriends.Enums.RecommendationContextType

require(PYMKCarousel.Common.OmniTypes)

local Constants = require(PYMKCarousel.Common.Constants)
local v1 = {
    topicId = "topicId3",
    treatmentType = "FriendRecommendationCarousel",
    topic = "",
    recommendations = {
        {
            contentId = "RecommendedFriend1",
            contentType = "RecommendedFriend",
            contentMetadata = {
                rank = "10",
                recommendationRequestId = "recommendationSessionId",
                hasPendingFriendRequest = Constants.BE_FALSE_VALUE,
            },
        },
        {
            contentId = "RecommendedFriend2",
            contentType = "RecommendedFriend",
            contentMetadata = {
                rank = "5",
                mutualFriendsCount = "5",
                recommendationRequestId = "recommendationSessionId",
                contextType = RecommendationContextType.MutualFriends.rawValue(),
                hasPendingFriendRequest = Constants.BE_TRUE_VALUE,
            },
        },
        {
            contentId = "RecommendedFriend3",
            contentType = "RecommendedFriend",
            contentMetadata = {
                rank = "8",
                recommendationRequestId = "recommendationSessionId",
                contextType = RecommendationContextType.Frequents.rawValue(),
                hasPendingFriendRequest = Constants.BE_FALSE_VALUE,
            },
        },
        {
            contentStringId = "RecommendedFriend4",
            contentId = "",
            contentType = "RecommendedFriend",
            contentMetadata = {
                rank = "1",
                recommendationRequestId = "recommendationSessionId",
                contextType = RecommendationContextType.Contacts.rawValue(),
                hasPendingFriendRequest = Constants.BE_FALSE_VALUE,
            },
        },
    },
}
local v2 = {
    RecommendedFriend1 = {
        userName = "userName1",
        displayName = "displayName1",
        userId = "RecommendedFriend1",
        mutualFriendDisplayName = {},
        contextType = RecommendationContextType.Frequents.rawValue(),
    },
    RecommendedFriend2 = {
        userName = "userName2",
        displayName = "displayName2",
        userId = "RecommendedFriend2",
        mutualFriendDisplayName = {},
        contextType = RecommendationContextType.None.rawValue(),
    },
    RecommendedFriend3 = {
        userName = "userName3",
        displayName = "displayName3",
        userId = "RecommendedFriend3",
        contextType = "NotCorrect",
        mutualFriendDisplayName = {},
    },
    RecommendedFriend4 = {
        AvatarThumbnailUrl = "AvatarImageUrl",
        ContactId = "ContactId",
        ContactName = "ContactName",
        HeadshotThumbnailUrl = "HeadshotImageUrl",
        userId = "0",
        contextType = RecommendationContextType.Contacts.rawValue(),
        mutualFriendDisplayName = {},
    },
}
local v3 = {
    {
        topicId = "topicId1",
        treatmentType = "Carousel",
        topic = "TopicGames1",
        recommendations = {
            {contentId = "Game1", contentType = "Game", contentMetadata = {}},
            {contentId = "Game2", contentType = "Game", contentMetadata = {}},
        },
    },
    {
        topicId = "topicId2",
        treatmentType = "Carousel",
        topic = "TopicGames2",
        recommendations = {{contentId = "Game3", contentType = "Game", contentMetadata = {}}},
    },
}
local v4 = {
    Game1 = {
        universeId = "universeId1",
        name = "name1",
        totalUpVotes = 123,
        totalDownVotes = 123,
        placeId = "placeId1",
        playerCount = 123,
    },
    Game2 = {
        universeId = "universeId2",
        name = "name2",
        totalUpVotes = 123,
        totalDownVotes = 123,
        placeId = "placeId2",
        playerCount = 123,
    },
    Game3 = {
        universeId = "universeId3",
        name = "name3",
        totalUpVotes = 123,
        totalDownVotes = 123,
        placeId = "placeId3",
        playerCount = 123,
    },
}

return {
    withoutContent = {
        type = "AddOmniRecommendations",
        recommendationsId = "recommendationsId",
        pageType = "Home",
        sortsExpirationTime = 2434324,
        recommendations = {},
    },
    withRecommendedFriends = {
        type = "AddOmniRecommendations",
        recommendationsId = "recommendationsId",
        pageType = "Home",
        sortsExpirationTime = 2434324,
        recommendations = {
            Home = {
                omniSessionId = "omniSessionId1",
                sorts = {v3[1], v3[2], v1},
                metadata = {CatalogAsset = {}, CatalogBundle = {}, RecommendedFriend = v2, Game = v4},
            },
        },
    },
    withoutRecommendedFriends = {
        type = "AddOmniRecommendations",
        recommendationsId = "recommendationsId",
        pageType = "Home",
        sortsExpirationTime = 2434324,
        recommendations = {
            Home = {
                omniSessionId = "omniSessionId1",
                sorts = {v3[1], v3[2]},
                metadata = {CatalogAsset = {}, CatalogBundle = {}, RecommendedFriend = {}, Game = v4},
            },
        },
    },
    invalidRecommendedFriendsSort = {
        type = "AddOmniRecommendations",
        recommendationsId = "recommendationsId",
        pageType = "Home",
        sortsExpirationTime = 2434324,
        recommendations = {
            Home = {
                omniSessionId = "omniSessionId1",
                sorts = {
                    v3[1],
                    v3[2],
                    {topicId = "topicId3", treatmentType = "FriendRecommendationCarousel", topic = ""},
                },
                metadata = {CatalogAsset = {}, CatalogBundle = {}, RecommendedFriend = {}, Game = v4},
            },
        },
    },
    recommendedFriendMetadata = v2,
    recommendedFriendSort = v1,
}