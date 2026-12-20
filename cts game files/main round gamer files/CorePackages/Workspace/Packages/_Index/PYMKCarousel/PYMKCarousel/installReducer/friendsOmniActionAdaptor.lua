-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.installReducer.friendsOmniActionAdaptor
-- Decompile time: 3.32 ms

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local dependencies = require(PYMKCarousel.dependencies)
local RoduxFriends = dependencies.RoduxFriends
local Players = dependencies.Players
local llama = dependencies.llama
local transformOmniRecommendationsToActions = require(script.Parent.transformOmniRecommendationsToActions)

require(PYMKCarousel.Common.OmniTypes)

local Constants = require(PYMKCarousel.Common.Constants)
local RecommendationContextType = RoduxFriends.Enums.RecommendationContextType
local SocialCommon = dependencies.SocialCommon
local RecommendationSourceEnum = SocialCommon.Enums.RecommendationSourceEnum
local ContextualInfoTypes = SocialCommon.Enums.ContextualInfoTypes

local function v1(a1) -- Line: 16; upvalues: RecommendationContextType (val); types: a1: string?
    local v1 = RecommendationContextType.fromRawValue(a1)
    return v1 and v1 ~= RecommendationContextType.None
end

local function u32(a1, a2, a3)
    -- Line: 21
    -- upvalues: RecommendationContextType (val), ContextualInfoTypes (val), Constants (val)
    -- types: a2: number
    local v1 = RecommendationContextType.fromRawValue(a1.contextType)
    local contextType_2 = if not (v1 and v1 ~= RecommendationContextType.None) then
        a3.contextType
    else
        a1.contextType
    local v2 = a3.mutualFriendsCount and tonumber(a3.mutualFriendsCount) or 0

    if contextType_2 == RecommendationContextType.MutualFriends.rawValue() and v2 == 0 then
        contextType_2 = RecommendationContextType.None.rawValue()
    end

    local v3 = if contextType_2 ~= ContextualInfoTypes.Contacts then
        nil
    else
        {
            avatarImageUrl = a1.AvatarThumbnailUrl,
            headshotImageUrl = a1.HeadshotThumbnailUrl,
        }
    v1 = {}
    local ContactId = if contextType_2 ~= ContextualInfoTypes.Contacts then
        tostring(a1.userId)
    else
        a1.ContactId
    v1.id = ContactId
    v1.contextType = contextType_2
    v1.mutualFriendsList = a1.mutualFriendDisplayName
    v1.rank = if not a3.rank then a2 else tonumber(a3.rank)
    v1.mutualFriendsCount = v2
    v1.hasIncomingFriendRequest = a3.hasPendingFriendRequest == Constants.BE_TRUE_VALUE
    v1.thumbnailEntities = v3
    v1.contactId = a1.ContactId
    v1.displayName = a1.ContactName

    return v1
end

local function u33(a1, a2, a3)
    -- Line: 57
    -- upvalues: Players (val), RoduxFriends (val), u32 (val)
    -- types: a2: number
    local LocalPlayer = Players.LocalPlayer
    assert(LocalPlayer, "LocalPlayer must be non-nil")

    return RoduxFriends.Actions.RecommendationCreated({baseUserId = tostring(LocalPlayer.UserId), recommendedUser = u32(a1, a2, a3)})
end

local function u34(a1, a2) -- Line: 72; upvalues: llama (val), RoduxFriends (val), RecommendationSourceEnum (val)
    return RoduxFriends.Actions.RecommendationSourceCreated({
        source = RecommendationSourceEnum.HomepagePYMKCarousel,
        recommendationIds = llama.Dictionary.keys(
            a2 or {}
        ),
    })
end

return function(a1) -- Line: 84; upvalues: transformOmniRecommendationsToActions (val), u33 (val), u34 (val)
    return {
        AddContentMetadata = function(a1) -- Line: 86
            return {a1}
        end,
        AddOmniRecommendations = function(a1_2)
            -- Line: 91
            -- upvalues: transformOmniRecommendationsToActions (upval), a1 (val), u33 (upval), u34 (upval)
            return transformOmniRecommendationsToActions(
                a1_2.recommendations or {},
                a1,
                u33,
                u34
            )
        end,
    }
end