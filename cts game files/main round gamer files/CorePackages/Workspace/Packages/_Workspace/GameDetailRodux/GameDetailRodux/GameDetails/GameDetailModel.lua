-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.GameDetails.GameDetailModel
-- Decompile time: 4.58 ms

local Parent = script:FindFirstAncestor("GameDetailRodux").Parent
local DateTime = require(Parent.Time).DateTime
local getZendeskUrl = require(Parent.DiscoveryUtils).getZendeskUrl
local FFlagLuaAppEdpNonSduiBuildAttribution = (require(Parent.SharedFlags)).FFlagLuaAppEdpNonSduiBuildAttribution
local u18 = {}

function u18.new() -- Line: 53
    return {}
end

function u18.mock(a1, a2, a3) -- Line: 59; upvalues: u18 (val), DateTime (val)
    local v1 = u18.new()
    local v2 = DateTime.new()
    local v3 = DateTime.fromUnixTimestamp(v2:GetUnixTimestamp() + 60)
    v1.id = a1
    v1.rootPlaceId = "370731277"
    v1.name = a2
    v1.description = "This is MeepCity"
    v1.creator = {
        id = 123247,
        name = "alexnewtron",
        type = "User",
        isRNVAccount = false,
        hasVerifiedBadge = false,
    }
    v1.price = nil
    v1.isExperimental = false
    v1.allowedGearGenres = {"TownAndCity"}
    v1.allowedGearCategories = {}
    v1.playing = 49252
    v1.visits = 2358954901
    v1.maxPlayers = a3 or 110
    v1.created = v2:GetIsoDate()
    v1.updated = v3:GetIsoDate()
    v1.studioAccessToApisAllowed = true
    v1.universeAvatarType = "MorphToR15"
    v1.genre = "Town and City"
    v1.genre_l1 = "Test Genre"
    v1.genre_l2 = "Test Subgenre"

    return v1
end

function u18.fromJsonData(a1)
    -- Line: 93
    -- upvalues: u18 (val), getZendeskUrl (val), FFlagLuaAppEdpNonSduiBuildAttribution (val)
    local v1 = u18.new()
    v1.id = tostring(a1.id)
    v1.rootPlaceId = tostring(a1.rootPlaceId)
    v1.name = a1.name
    v1.description = a1.description
    v1.creator = {
        id = a1.creator.id,
        name = a1.creator.name,
        type = a1.creator.type,
        isRNVAccount = a1.creator.isRNVAccount,
        hasVerifiedBadge = a1.creator.hasVerifiedBadge,
    }
    v1.price = a1.price
    v1.isExperimental = a1.isExperimental
    v1.allowedGearGenres = a1.allowedGearGenres
    v1.allowedGearCategories = a1.allowedGearCategories
    v1.playing = a1.playing
    v1.visits = a1.visits
    v1.maxPlayers = a1.maxPlayers
    v1.created = a1.created
    v1.updated = a1.updated
    v1.studioAccessToApisAllowed = a1.studioAccessToApisAllowed
    v1.universeAvatarType = a1.universeAvatarType
    v1.genre = a1.genre
    v1.genre_l1 = a1.genre_l1
    v1.genre_l2 = a1.genre_l2
    v1.licenseDescription = a1.licenseDescription
    v1.localizedFiatPrice = a1.localizedFiatPrice
    v1.refundLink = a1.refundLink

    if a1.refundPolicy then
        v1.refundPolicy = {
            policyText = a1.refundPolicy.policyText,
            learnMoreUrl = getZendeskUrl(a1.refundPolicy.learnMoreBaseUrl, a1.refundPolicy.locale, a1.refundPolicy.articleId),
        }
    end

    if FFlagLuaAppEdpNonSduiBuildAttribution then
        v1.creationSource = a1.creationSource
    end

    return v1
end

return u18