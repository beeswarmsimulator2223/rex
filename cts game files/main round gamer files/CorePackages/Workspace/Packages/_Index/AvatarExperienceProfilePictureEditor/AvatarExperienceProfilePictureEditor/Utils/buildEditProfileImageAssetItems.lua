-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Utils.buildEditProfileImageAssetItems
-- Decompile time: 3.98 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent

require(AvatarExperienceProfilePictureEditor.Components.AssetPicker.AssetPickerTile)

local UserLib = require(Parent.UserLib)
local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions
local Constants = UserLib.Utils.Constants

require(AvatarExperienceProfilePictureEditor.Hooks.useOwnedEmotes)
require(AvatarExperienceProfilePictureEditor.Hooks.useRecommendedEmotes)
require(AvatarExperienceProfilePictureEditor.Utils.mapWidgetContentToFrameItems)

local getRecommendationPriceLineContent = require(AvatarExperienceProfilePictureEditor.Utils.getRecommendationPriceLineContent)

local function buildOwnedEmoteItems(a1)
    -- Line: 35
    -- upvalues: getRbxthumbWithTypeSizeAndOptions (val), Constants (val)
    -- types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(
            v1,
            {
                id = j.id,
                label = j.label,
                image = getRbxthumbWithTypeSizeAndOptions(j.id, Constants.RbxthumbTypes.Asset, 150),
            }
        )
    end

    return v1
end

local function buildRecommendedEmoteItems(a1, a2, a3)
    -- Line: 50
    -- upvalues: getRbxthumbWithTypeSizeAndOptions (val), Constants (val), getRecommendationPriceLineContent (val)
    -- types: a1: table, a2: table, a3: string
    local v1 = {}
    local v2 = {}

    for i, j in a1 do
        v2[j.id] = true
    end

    for k, n in a2 do
        if not v2[n.id] then
            table.insert(
                v1,
                {
                    id = n.id,
                    label = n.label,
                    image = getRbxthumbWithTypeSizeAndOptions(n.id, Constants.RbxthumbTypes.Asset, 150),
                    priceLineContent = getRecommendationPriceLineContent({
                        priceInRobux = n.priceInRobux,
                        lowestPrice = n.lowestPrice,
                        priceStatus = n.priceStatus,
                        freeLabel = a3,
                    }),
                }
            )
        end
    end

    return v1
end

local function buildCombinedEmoteItems(a1, a2) -- Line: 81; types: a1: table, a2: table
    local v1 = table.clone(a1)

    for i, j in a2 do
        table.insert(v1, j)
    end

    return v1
end

local function buildFrameAssetItems(a1) -- Line: 92; types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(
            v1,
            {id = j.id, label = j.label, image = j.image}
        )
    end

    return v1
end

return function(a1)
    -- Line: 107
    -- upvalues: buildOwnedEmoteItems (val), buildRecommendedEmoteItems (val), buildFrameAssetItems (val)
    -- types: a1: table
    local v1 = buildOwnedEmoteItems(a1.ownedEmotes)
    local v2 = buildRecommendedEmoteItems(a1.ownedEmotes, a1.recommendedEmotes, a1.freeLabel)
    local v3 = {ownedEmoteItems = v1, recommendedEmoteItems = v2}
    local v4 = table.clone(v1)

    for i, j in v2 do
        table.insert(v4, j)
    end

    v3.combinedEmoteItems = v4
    v3.frameAssetItems = buildFrameAssetItems(a1.frameItems)

    return v3
end