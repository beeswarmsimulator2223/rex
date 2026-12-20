-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Services.Network
-- Decompile time: 12.30 ms

local CorePackages = game:GetService("CorePackages")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local Promise = require(CorePackages.Packages.Promise)
local AvatarEditorService = game:GetService("AvatarEditorService")
local Url = require(CorePackages.Workspace.Packages.Http).Url

require(CorePackages.Packages.LuauPolyfill)
require(CorePackages.Workspace.Packages.AvatarExperienceInspectAndBuy)

local u47 = string.format("https://develop.%s", Url.DOMAIN)
local u53 = game:DefineFastString("InspectAndBuyFeature", "InspectAndBuy")

local function request(a1, a2, a3, a4) -- Line: 27; upvalues: HttpService (val)
    return (HttpService:RequestInternal(a1)):Start(function(a1, a2_2)
        -- Line: 28
        -- upvalues: a2 (val), HttpService (upval), a3 (val), a4 (val)
        if a1 and a2_2.StatusCode == 200 then
            local Body_2
            local v1 = true

            if not a2 or a2_2.Body == "null" then
                Body_2 = a2_2.Body
            else
                local success, err = pcall(HttpService.JSONDecode, HttpService, a2_2.Body)
                v1 = success
                Body_2 = err
            end

            if v1 then
                a3(Body_2)
                return
            end

            a4("Could not parse JSON.")

            return
        end

        a4(a2_2)
    end)
end

local function createYieldingPromise(a1, a2) -- Line: 50; upvalues: u53 (val), Promise (val), HttpService (val)
    local Headers = a1.Headers or {}
    a1.Headers = Headers
    a1.Headers["rbx-client-feature"] = u53

    return Promise.new(function(a1_2, a2_2) -- Line: 53; upvalues: a1 (val), a2 (val), HttpService (upval)
        coroutine.wrap(function()
            -- Line: 54
            -- upvalues: a1 (upval), a2 (upval), a1_2 (val), a2_2 (val), HttpService (upval)
            local v1 = a1
            local u1 = a2
            local u2 = a1_2
            local u3 = a2_2

            ;(HttpService:RequestInternal(v1)):Start(function(a1, a2)
                -- Line: 28
                -- upvalues: u1 (val), HttpService (upval), u2 (val), u3 (val)
                if a1 and a2.StatusCode == 200 then
                    local Body_2
                    local v1 = true

                    if not u1 or a2.Body == "null" then
                        Body_2 = a2.Body
                    else
                        local success, err = pcall(HttpService.JSONDecode, HttpService, a2.Body)
                        v1 = success
                        Body_2 = err
                    end

                    if v1 then
                        u2(Body_2)
                        return
                    end

                    u3("Could not parse JSON.")

                    return
                end

                u3(a2)
            end)
        end)()
    end)
end

local function getPreviewAvatar(a1) -- Line: 63; upvalues: Url (val), HttpService (val), createYieldingPromise (val)
    return createYieldingPromise(
        {
            Method = "POST",
            Url = Url.APIS_URL .. "look-api/v1/looks/purchase-details",
            Body = HttpService:JSONEncode({assets = a1}),
            Headers = {["Content-Type"] = "application/json"},
        },
        true
    )
end

local function getProductInfo(a1) -- Line: 81; upvalues: Promise (val), MarketplaceService (val)
    return Promise.new(function(a1_2, a2) -- Line: 82; upvalues: MarketplaceService (upval), a1 (val)
        local success, err = pcall(function() -- Line: 83; upvalues: MarketplaceService (upval), a1 (upval)
            return MarketplaceService:GetProductInfoAsync(a1)
        end)

        if success then
            a1_2(err)
            return
        end

        a2("Failure in getProductInfo: ", (tostring(err)))
    end)
end

local function getBatchItemDetails(a1, a2) -- Line: 98; upvalues: Promise (val), AvatarEditorService (val)
    return Promise.new(function(a1_2, a2_2) -- Line: 99; upvalues: AvatarEditorService (upval), a1 (val), a2 (val)
        local success, err = pcall(function()
            -- Line: 100
            -- upvalues: AvatarEditorService (upval), a1 (upval), a2 (upval)
            return AvatarEditorService:GetBatchItemDetailsAsync(a1, a2)
        end)

        if success then
            a1_2(err)
            return
        end

        a2_2("Failure in batchGetItemDetails: ", (tostring(err)))
    end)
end

local function getBatchItemDetailsV2(a1)
    -- Line: 117
    -- upvalues: Url (val), HttpService (val), createYieldingPromise (val)
    -- types: a1: table
    return createYieldingPromise(
        {
            Method = "POST",
            Url = Url.CATALOG_URL .. "v1/catalog/items/details",
            Body = HttpService:JSONEncode({items = a1}),
            Headers = {["Content-Type"] = "application/json"},
        },
        true
    )
end

local function getItemDetails(a1, a2) -- Line: 135; upvalues: Promise (val), AvatarEditorService (val)
    return Promise.new(function(a1_2, a2_2) -- Line: 136; upvalues: AvatarEditorService (upval), a1 (val), a2 (val)
        local success, err = pcall(function()
            -- Line: 137
            -- upvalues: AvatarEditorService (upval), a1 (upval), a2 (upval)
            return AvatarEditorService:GetItemDetailsAsync(a1, a2)
        end)

        if success then
            a1_2(err)
            return
        end

        a2_2("Failure in getItemDetails: ", (tostring(err)))
    end)
end

local function getPlayerName(a1) -- Line: 152; upvalues: Promise (val), Players (val)
    return Promise.new(function(a1_2, a2) -- Line: 153; upvalues: Players (upval), a1 (val)
        local success, err = pcall(function() -- Line: 154; upvalues: Players (upval), a1 (upval)
            return Players:GetNameFromUserIdAsync(a1)
        end)

        if success then
            a1_2(err)
            return
        end

        a2("Failure in getPlayerName: ", (tostring(err)))
    end)
end

local function getAssetBundles(a1) -- Line: 169; upvalues: Url (val), createYieldingPromise (val)
    return createYieldingPromise(
        {
            Method = "GET",
            Url = Url.CATALOG_URL .. "v1/assets/" .. (tostring(a1)) .. "/bundles",
        },
        true
    )
end

local function getHumanoidDescriptionFromCostumeId(a1) -- Line: 182; upvalues: Promise (val), Players (val)
    return Promise.new(function(a1_2, a2) -- Line: 183; upvalues: Players (upval), a1 (val)
        spawn(function() -- Line: 184; upvalues: Players (upval), a1 (upval), a1_2 (val)
            local HumanoidDescriptionFromOutfitIdAsync = Players:GetHumanoidDescriptionFromOutfitIdAsync(a1)

            if HumanoidDescriptionFromOutfitIdAsync then
                a1_2(HumanoidDescriptionFromOutfitIdAsync)
            end
        end)
    end)
end

local function getAssetFavoriteCount(a1) -- Line: 197; upvalues: Url (val), createYieldingPromise (val)
    return createYieldingPromise(
        {
            Method = "GET",
            Url = Url.CATALOG_URL .. "v1/favorites/assets/" .. (tostring(a1)) .. "/count",
        },
        false
    )
end

local function getBundleFavoriteCount(a1) -- Line: 210; upvalues: Url (val), createYieldingPromise (val)
    return createYieldingPromise(
        {
            Method = "GET",
            Url = Url.CATALOG_URL .. "v1/favorites/bundles/" .. (tostring(a1)) .. "/count",
        },
        false
    )
end

local function getFavoriteForAsset(a1) -- Line: 223; upvalues: Players (val), Url (val), createYieldingPromise (val)
    return createYieldingPromise(
        {
            Method = "GET",
            Url = Url.CATALOG_URL
                .. "v1/favorites/users/"
                    .. (tostring(Players.LocalPlayer.UserId))
                        .. "/assets/" .. (tostring(a1)) .. "/favorite",
        },
        true
    )
end

local function getFavoriteForBundle(a1) -- Line: 242; upvalues: Players (val), Url (val), createYieldingPromise (val)
    return createYieldingPromise(
        {
            Method = "GET",
            Url = Url.CATALOG_URL
                .. "v1/favorites/users/"
                    .. (tostring(Players.LocalPlayer.UserId))
                        .. "/bundles/" .. (tostring(a1)) .. "/favorite",
        },
        true
    )
end

local function createFavoriteForAsset(a1)
    -- Line: 261
    -- upvalues: Players (val), Url (val), HttpService (val), createYieldingPromise (val)
    return createYieldingPromise(
        {
            Method = "POST",
            Url = Url.CATALOG_URL
                .. "v1/favorites/users/"
                    .. (tostring(Players.LocalPlayer.UserId))
                        .. "/assets/" .. (tostring(a1)) .. "/favorite",
            Body = HttpService:JSONEncode({}),
        },
        true
    )
end

local function deleteFavoriteForAsset(a1)
    -- Line: 281
    -- upvalues: Players (val), Url (val), createYieldingPromise (val)
    return createYieldingPromise(
        {
            Method = "DELETE",
            Url = Url.CATALOG_URL
                .. "v1/favorites/users/"
                    .. (tostring(Players.LocalPlayer.UserId))
                        .. "/assets/" .. (tostring(a1)) .. "/favorite",
        },
        true
    )
end

local function createFavoriteForBundle(a1)
    -- Line: 300
    -- upvalues: Players (val), Url (val), HttpService (val), createYieldingPromise (val)
    return createYieldingPromise(
        {
            Method = "POST",
            Url = Url.CATALOG_URL
                .. "v1/favorites/users/"
                    .. (tostring(Players.LocalPlayer.UserId))
                        .. "/bundles/" .. (tostring(a1)) .. "/favorite",
            Body = HttpService:JSONEncode({}),
        },
        true
    )
end

local function deleteFavoriteForBundle(a1)
    -- Line: 320
    -- upvalues: Players (val), Url (val), createYieldingPromise (val)
    return createYieldingPromise(
        {
            Method = "DELETE",
            Url = Url.CATALOG_URL
                .. "v1/favorites/users/"
                    .. (tostring(Players.LocalPlayer.UserId))
                        .. "/bundles/" .. (tostring(a1)) .. "/favorite",
        },
        true
    )
end

local function getEconomyProductInfo(a1) -- Line: 339; upvalues: Url (val), createYieldingPromise (val)
    return createYieldingPromise(
        {
            Method = "GET",
            Url = Url.ECONOMY_URL .. "v1/products/" .. (tostring(a1)) .. "?showPurchasable=true",
        },
        true
    )
end

local function getModelFromUserId(a1) -- Line: 352; upvalues: Promise (val), Players (val)
    return Promise.new(function(a1_2, a2) -- Line: 353; upvalues: Players (upval), a1 (val)
        spawn(function() -- Line: 354; upvalues: Players (upval), a1 (upval), a1_2 (val), a2 (val)
            local v1 = Players:CreateHumanoidModelFromUserIdAsync(a1)

            if v1 then
                a1_2(v1)
                return
            end

            a2("Failure in getModelFromUserId")
        end)
    end)
end

local function getCollectibleResellableInstances(a1, a2)
    -- Line: 369
    -- upvalues: Url (val), createYieldingPromise (val)
    return createYieldingPromise(
        {
            Method = "GET",
            Url = string.format(
                "%smarketplace-sales/v1/item/%s/resellable-instances?%s",
                Url.APIS_URL,
                a1,
                (Url:makeQueryString({ownerType = "User", cursor = "", limit = 500, ownerId = tostring(a2)}))
            ),
        },
        true
    )
end

local function getVersionInfo(a1) -- Line: 386; upvalues: u47 (val), createYieldingPromise (val)
    return createYieldingPromise(
        {Method = "GET", Url = string.format("%sv1/assets/%s/saved-versions", u47, a1)},
        true
    )
end

local function getExperiencePlayability(a1) -- Line: 395; upvalues: Url (val), createYieldingPromise (val)
    return createYieldingPromise(
        {
            Method = "GET",
            Url = string.format("%sv1/games/multiget-playability-status?universeIds=%s", Url.GAME_URL, a1),
        },
        true
    )
end

local function getExperienceInfo(a1) -- Line: 404; upvalues: Url (val), createYieldingPromise (val)
    return createYieldingPromise(
        {
            Method = "GET",
            Url = string.format("%sv1/games?universeIds=%s", Url.GAME_URL, a1),
        },
        true
    )
end

return {
    new = function()
        -- Line: 415
        -- upvalues: getProductInfo (val), getEconomyProductInfo (val), getPlayerName (val), getAssetBundles (val)
        -- upvalues: getHumanoidDescriptionFromCostumeId (val), getAssetFavoriteCount (val)
        -- upvalues: getBundleFavoriteCount (val), getFavoriteForAsset (val), getFavoriteForBundle (val)
        -- upvalues: createFavoriteForAsset (val), deleteFavoriteForAsset (val), createFavoriteForBundle (val)
        -- upvalues: deleteFavoriteForBundle (val), getModelFromUserId (val), getCollectibleResellableInstances (val)
        -- upvalues: getVersionInfo (val), getExperiencePlayability (val), getExperienceInfo (val), getItemDetails (val)
        -- upvalues: getPreviewAvatar (val), getBatchItemDetails (val), getBatchItemDetailsV2 (val)
        local v1 = {
            getProductInfo = getProductInfo,
            getEconomyProductInfo = getEconomyProductInfo,
            getPlayerName = getPlayerName,
            getAssetBundles = getAssetBundles,
            getHumanoidDescriptionFromCostumeId = getHumanoidDescriptionFromCostumeId,
            getAssetFavoriteCount = getAssetFavoriteCount,
            getBundleFavoriteCount = getBundleFavoriteCount,
            getFavoriteForAsset = getFavoriteForAsset,
            getFavoriteForBundle = getFavoriteForBundle,
            createFavoriteForAsset = createFavoriteForAsset,
            deleteFavoriteForAsset = deleteFavoriteForAsset,
            createFavoriteForBundle = createFavoriteForBundle,
            deleteFavoriteForBundle = deleteFavoriteForBundle,
            getModelFromUserId = getModelFromUserId,
            getCollectibleResellableInstances = getCollectibleResellableInstances,
            getVersionInfo = getVersionInfo,
            getExperiencePlayability = getExperiencePlayability,
            getExperienceInfo = getExperienceInfo,
            getItemDetails = getItemDetails,
            getPreviewAvatar = getPreviewAvatar,
            getBatchItemDetails = getBatchItemDetails,
            getBatchItemDetailsV2 = getBatchItemDetailsV2,
        }
        local v2 = {
            __tostring = function() -- Line: 448
                return "Service(Network)"
            end,
        }

        setmetatable(v1, v2)

        return v1
    end,
}