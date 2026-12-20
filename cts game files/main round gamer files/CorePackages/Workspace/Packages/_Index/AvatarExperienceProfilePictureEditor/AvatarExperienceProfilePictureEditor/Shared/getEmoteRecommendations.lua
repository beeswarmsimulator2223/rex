-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Shared.getEmoteRecommendations
-- Decompile time: 2.04 ms

local Parent = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent
local Http = require(Parent.Http)
local Constants = require(script.Parent.Parent.Constants)
local normalize = require(Parent.AvatarExperienceCommon).Utils.normalize
local Url = Http.Url
local normalizeNumber = normalize.normalizeNumber
local normalizeString = normalize.normalizeString
local u26 = tostring(Enum.AvatarAssetType.EmoteAnimation.Value)

return {
    EMOTE_ASSET_TYPE_ID = u26,
    buildEmoteRecommendationsUrl = function(a1) -- Line: 34; upvalues: Url (val), u26 (val); types: a1: number
        return (("%*v2/recommendations/user-inventory?assetTypeId=%*&%*"):format(
            Url.CATALOG_URL,
            u26,
            (Url:makeQueryString({details = true, numItems = a1}))
        ))
    end,
    parseEmoteRecommendationsResponse = function(a1) -- Line: 42; upvalues: normalizeString (val), normalizeNumber (val)
        local data, name, v1, v2

        if typeof(if not a1 then nil else a1.data) ~= "table" then
            return {}
        end

        local v3 = {}
        local v4 = nil
        local v5 = nil

        for i, j in data, v4, v5 do
            if typeof(j) == "table" and j.id ~= nil then
                name = j.name
                v2 = normalizeString(j.priceStatus)
                v1 = {id = tostring(j.id)}
                v1.label = if typeof(name) ~= "string" then "" else name
                v1.priceInRobux = normalizeNumber(j.price)
                v1.lowestPrice = normalizeNumber(j.lowestPrice)
                v1.priceStatus = if v2 == nil then nil else if v2 == "" then nil else v2

                table.insert(v3, v1)
            end
        end

        return v3
    end,
    getEmoteRecommendationsUrl = function(a1) -- Line: 65; upvalues: Constants (val), Url (val), u26 (val); types: a1: table?
        return (("%*v2/recommendations/user-inventory?assetTypeId=%*&%*"):format(
            Url.CATALOG_URL,
            u26,
            (Url:makeQueryString({
                details = true,
                numItems = (a1 or {}).numItems or Constants.RecommendedEmoteCount,
            }))
        ))
    end,
}