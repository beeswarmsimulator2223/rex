-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameModels.GameModels.GameInfoModel
-- Decompile time: 5.65 ms

local Parent = script:FindFirstAncestor("GameModels").Parent
local Result = require(Parent.Result)
local trim = require(Parent.LuauPolyfill).String.trim

require(Parent.DiscoveryTypes)

local FFlagEnableTopSongsSort = (require(Parent.SharedFlags)).FFlagEnableTopSongsSort
local FFlagLuaAppNonSduiEmphasisTileIarcRatingIcon = require(Parent.SharedFlags).FFlagLuaAppNonSduiEmphasisTileIarcRatingIcon
local FFlagLuaAppNonSduiStandardTileIarcRatingIcon = (require(Parent.SharedFlags)).FFlagLuaAppNonSduiStandardTileIarcRatingIcon
local u29 = {}

function u29.new(a1, a2, a3) -- Line: 17; upvalues: trim (val); types: a1: string, a2: string, a3: string
    return {universeId = a1, placeId = a2, name = trim(a3)}
end

function u29._fromSharedJson(a1, a2)
    -- Line: 27
    -- upvalues: FFlagLuaAppNonSduiEmphasisTileIarcRatingIcon (val), FFlagLuaAppNonSduiStandardTileIarcRatingIcon (val)
    a1.ageRecommendationDisplayName = a2.ageRecommendationDisplayName
    a1.minimumAge = a2.minimumAge
    a1.contentMaturity = a2.contentMaturity
    a1.playerCount = a2.playerCount
    a1.primaryWideAssetId = if not a2.primaryMediaAsset
        or not a2.primaryMediaAsset.wideImageAssetId then
        nil
    else
        tostring(a2.primaryMediaAsset.wideImageAssetId)
    a1.primaryWideListId = if not a2.primaryMediaAsset
        or not a2.primaryMediaAsset.wideImageListId then
        nil
    else
        tostring(a2.primaryMediaAsset.wideImageListId)
    a1.totalDownVotes = a2.totalDownVotes
    a1.totalUpVotes = a2.totalUpVotes
    a1.defaultLayoutData = a2.defaultLayoutData
    a1.layoutDataBySort = a2.layoutDataBySort

    if FFlagLuaAppNonSduiEmphasisTileIarcRatingIcon or FFlagLuaAppNonSduiStandardTileIarcRatingIcon then
        a1.ratingAuthority = a2.ratingAuthority
        a1.ageRatingDisplayText = a2.ageRatingDisplayText
        a1.ratingMinimizedIconContentId = a2.ratingMinimizedIconContentId
        a1.ratingMinimizedIconAspectRatio = a2.ratingMinimizedIconAspectRatio
        a1.ratingFullIconContentId = a2.ratingFullIconContentId
        a1.ratingFullIconAspectRatio = a2.ratingFullIconAspectRatio
    end
end

function u29.mock() -- Line: 52; upvalues: u29 (val)
    local v1 = u29.new("149757", "10395446", "test")
    u29._fromSharedJson(
        v1,
        {
            ageRecommendationDisplayName = "Ages 13+",
            minimumAge = 13,
            contentMaturity = "moderate",
            playerCount = 5,
            totalDownVotes = 2564,
            totalUpVotes = 10970,
            primaryMediaAsset = {wideImageAssetId = "12046435434"},
        }
    )

    v1.creatorId = "22915773"
    v1.creatorName = "Jaegerblox"
    v1.defaultLayoutData = {}
    v1.friendActivityTitle = "Friend Activity"
    v1.friendVisitedString = "1 Friend visited"
    v1.friendVisits = {{userId = "1894536079"}}
    v1.layoutDataBySort = {}

    return v1
end

function u29.fromGamesApi(a1) -- Line: 84; upvalues: Result (val), u29 (val)
    if type(a1.universeId) ~= "number" and type(a1.universeId) ~= "string" then
        return Result.error("GameInfoModel.fromGamesApi expects universeId to be a number or a string")
    end

    if type(a1.placeId) ~= "number" and type(a1.placeId) ~= "string" then
        return Result.error("GameInfoModel.fromGamesApi expects placeId to be a number or a string")
    end

    if type(a1.creatorId) ~= "number" and type(a1.creatorId) ~= "string" then
        return Result.error("GameInfoModel.fromGamesApi expects creatorId to be a number or a string")
    end

    local v1 = u29.new(tostring(a1.universeId), tostring(a1.placeId), a1.name)
    u29._fromSharedJson(v1, a1)

    v1.creatorId = tostring(a1.creatorId)
    v1.creatorName = a1.creatorName

    return Result.success(v1)
end

function u29.fromExperienceApi(a1) -- Line: 103; upvalues: Result (val), u29 (val)
    if type(a1.universeId) ~= "number" and type(a1.universeId) ~= "string" then
        return Result.error("Game.fromJsonData expects universeId to be a number or a string")
    end

    if type(a1.rootPlaceId) ~= "number" and type(a1.rootPlaceId) ~= "string" then
        return Result.error("Game.fromJsonData expects placeId to be a number or a string")
    end

    local v1 = u29.new(tostring(a1.universeId), tostring(a1.rootPlaceId), a1.name)
    u29._fromSharedJson(v1, a1)

    return Result.success(v1)
end

function u29.fromOmniApi(a1) -- Line: 117; upvalues: Result (val), u29 (val)
    if type(a1.universeId) ~= "number" and type(a1.universeId) ~= "string" then
        return Result.error("DiscoveryGame.fromJsonData expects universeId to be a number or a string")
    end

    if type(a1.rootPlaceId) ~= "number" and type(a1.rootPlaceId) ~= "string" then
        return Result.error("DiscoveryGame.fromJsonData expects rootPlaceId to be a number or a string")
    end

    local v1 = u29.new(tostring(a1.universeId), tostring(a1.rootPlaceId), a1.name)
    u29._fromSharedJson(v1, a1)

    v1.friendActivityTitle = a1.friendActivityTitle
    v1.friendVisitedString = a1.friendVisitedString
    v1.friendVisits = a1.friendVisits
    v1.navigationUniverseId = if not a1.navigationUid then nil else tostring(a1.navigationUid)

    return Result.success(v1)
end

function u29.fromOmniAutocompleteApi(a1) -- Line: 135; upvalues: Result (val), u29 (val)
    if type(a1.universeId) ~= "number" and type(a1.universeId) ~= "string" then
        return Result.error("GameInfoModel.fromOmniAutocompleteApi expects universeId to be a number or a string")
    end

    if type(a1.rootPlaceId) ~= "number" and type(a1.rootPlaceId) ~= "string" then
        return Result.error("GameInfoModel.fromOmniAutocompleteApi expects placeId to be a number or a string")
    end

    local v1 = u29.new(tostring(a1.universeId), tostring(a1.rootPlaceId), a1.name)
    u29._fromSharedJson(v1, a1)

    return Result.success(v1)
end

function u29.fromSearchApi(a1) -- Line: 149; upvalues: Result (val), u29 (val)
    if type(a1.universeId) ~= "number" and type(a1.universeId) ~= "string" then
        return Result.error("GameInfoModel.fromSearchApi expects universeId to be a number or a string")
    end

    if type(a1.rootPlaceId) ~= "number" and type(a1.rootPlaceId) ~= "string" then
        return Result.error("GameInfoModel.fromSearchApi expects rootPlaceId to be a number or a string")
    end

    if type(a1.creatorId) ~= "number" and type(a1.creatorId) ~= "string" then
        return Result.error("GameInfoModel.fromSearchApi expects creatorId to be a number or a string")
    end

    local v1 = u29.new(tostring(a1.universeId), tostring(a1.rootPlaceId), a1.name)
    u29._fromSharedJson(v1, a1)

    v1.creatorId = tostring(a1.creatorId)
    v1.creatorName = a1.creatorName

    return Result.success(v1)
end

if FFlagEnableTopSongsSort then
    function u29.fromMusicDiscoveryApi(a1) -- Line: 169; upvalues: Result (val), u29 (val)
        if type(a1.universeId) ~= "number" and type(a1.universeId) ~= "string" then
            return Result.error("GameInfoModel.fromMusicDiscoveryApi expects universeId to be a number or a string")
        end

        if type(a1.rootPlaceId) ~= "number" and type(a1.rootPlaceId) ~= "string" then
            return Result.error("GameInfoModel.fromMusicDiscoveryApi expects rootPlaceId to be a number or a string")
        end

        local v1 = u29.new(tostring(a1.universeId), tostring(a1.rootPlaceId), a1.name)
        v1.playerCount = a1.playerCount
        v1.totalDownVotes = a1.downVotes
        v1.totalUpVotes = a1.upVotes

        return Result.success(v1)
    end
end

return u29