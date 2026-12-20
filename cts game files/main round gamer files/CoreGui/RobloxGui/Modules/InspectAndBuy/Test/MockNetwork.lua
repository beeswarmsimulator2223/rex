-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Test.MockNetwork
-- Decompile time: 9.27 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Promise = require(CorePackages.Packages.Promise)
local PlayabilityStatusEnum = (require(CorePackages.Workspace.Packages.DiscoveryTypes)).PlayabilityStatusEnum
local u19 = {
    {id = 100425207, name = "Reinforced Wizard", assetType = {id = 8, name = "Hat"}},
    {id = 2510238627, name = "Rthro Run", assetType = {id = 53, name = "Run Animation"}},
    {id = 2807164805, name = "Mech Golem - Head", assetType = {id = 17, name = "Head"}},
}
local u26 = {
    data = {
        {
            id = 451,
            name = "test name",
            description = "test description",
            bundleType = "testBundleType",
            items = {
                {owned = false, id = 2510230574, name = "test asset name"},
                {owned = false, id = 2510233257, name = "test asset name 2"},
                {owned = false, type = "UserOutfit", id = 2510233258, name = "Outfit"},
            },
            creator = {id = 1, name = "test creator name"},
            product = {id = 480872498, isForSale = true, priceInRobux = 250},
        },
    },
}
local HumanoidDescription = Instance.new("HumanoidDescription")
HumanoidDescription.HatAccessory = 1
HumanoidDescription.LeftArm = 2
HumanoidDescription.ClimbAnimation = 3
HumanoidDescription.BodyTypeScale = 0.3
HumanoidDescription.LeftLegColor = Color3.new(0, 0, 0)
HumanoidDescription.GraphicTShirt = 4
local HumanoidDescription_2 = Instance.new("HumanoidDescription")

HumanoidDescription_2:SetEmotes({Wave = {1}, Laugh = {2}, Cheer = {3}})

local HumanoidDescription_3 = Instance.new("HumanoidDescription")
local u65 = {assetId = 123, userId = 401784814, created = ""}
local u66 = {
    Name = "test name",
    Description = "test description",
    PriceInRobux = 100,
    AssetId = 100425207,
    AssetTypeId = 8,
    ProductId = 18929548,
    Creator = {Id = 1, Name = "TEST CREATOR"},
}
local u68 = {Owned = true, IsPurchasable = false, Id = 100425207, ItemType = "Asset"}
local u69 = {purchasable = false, reason = "InsufficientFunds", price = 200, assetId = 10}
local u70 = {universeId = 13, isPlayable = true, playabilityStatus = PlayabilityStatusEnum.Playable}
local u72 = {name = "fakename", id = 13, rootPlaceId = 17}

local function getRobloxProductInfo(a1) -- Line: 145; upvalues: Cryo (val), u66 (val), Promise (val)
    return Promise.resolve(
        (Cryo.Dictionary.join(
            u66,
            {AssetId = a1}
        ))
    )
end

local function getProductInfo(a1) -- Line: 150; upvalues: Cryo (val), u66 (val), Promise (val)
    local v1 = Cryo.Dictionary.join(
        u66,
        {AssetId = a1}
    )
    v1.Creator.Id = 2

    return Promise.resolve(v1)
end

local function getItemDetails(a1, a2) -- Line: 156; upvalues: Cryo (val), u68 (val), Promise (val)
    return Promise.resolve(
        (Cryo.Dictionary.join(
            u68,
            {Id = a1, ItemType = a2}
        ))
    )
end

local function getBatchItemDetails(a1) -- Line: 161; upvalues: Cryo (val), u68 (val), Promise (val)
    local v1 = {}

    for i, v in ipairs(a1) do
        table.insert(
            v1,
            (Cryo.Dictionary.join(
                u68,
                {Id = v}
            ))
        )
    end

    return Promise.resolve(v1)
end

local u77 = {data = {{assetId = 17, creatingUniverseId = 13}}}

local function getVersionInfo(a1) -- Line: 183; upvalues: Cryo (val), u77 (val), Promise (val)
    return Promise.resolve(
        (Cryo.Dictionary.join(
            u77,
            {AssetId = a1}
        ))
    )
end

local function getExperiencePlayability(a1) -- Line: 188; upvalues: Cryo (val), u70 (val), Promise (val)
    return Promise.resolve({
        (Cryo.Dictionary.join(
            u70,
            {universeId = a1}
        )),
    })
end

local function getExperienceInfo(a1) -- Line: 193; upvalues: Cryo (val), u72 (val), Promise (val)
    return Promise.resolve({
        data = {
            (Cryo.Dictionary.join(
                u72,
                {id = a1}
            )),
        },
    })
end

local function getAssetBundles(a1) -- Line: 198; upvalues: Promise (val), u26 (val)
    return Promise.resolve(u26)
end

local function getPlayerName(a1) -- Line: 202; upvalues: Promise (val)
    return Promise.resolve("TEST")
end

local function createFavoriteForAsset(a1) -- Line: 206; upvalues: Promise (val)
    return Promise.resolve()
end

local function createFavoriteForBundle(a1) -- Line: 210; upvalues: Promise (val)
    return Promise.resolve()
end

local function deleteFavoriteForAsset(a1) -- Line: 214; upvalues: Promise (val)
    return Promise.resolve()
end

local function deleteFavoriteForBundle(a1) -- Line: 218; upvalues: Promise (val)
    return Promise.resolve()
end

local function getAssetFavoriteCount(a1) -- Line: 222; upvalues: Promise (val)
    return Promise.resolve(120)
end

local function getBundleFavoriteCount(a1) -- Line: 226; upvalues: Promise (val)
    return Promise.resolve(120)
end

local function getFavoriteForAsset(a1) -- Line: 230; upvalues: Promise (val), u65 (val)
    if a1 == "GetFavoriteModel" then
        return Promise.resolve(u65)
    end

    return Promise.resolve("null")
end

local function getFavoriteForBundle(a1) -- Line: 238; upvalues: Promise (val), u65 (val)
    if a1 == "GetFavoriteModel" then
        return Promise.resolve(u65)
    end

    return Promise.resolve("null")
end

local function getEconomyProductInfo(a1) -- Line: 246; upvalues: Promise (val), u69 (val)
    return Promise.resolve(u69)
end

local function getModelFromUserId(a1) -- Line: 250; upvalues: Promise (val)
    return Promise.resolve()
end

local function networkFailure(a1, a2) -- Line: 254; upvalues: Promise (val)
    return Promise.reject("Failed to access network service")
end

local v1 = {}
v1.__index = v1

function v1.new(a1, a2)
    -- Line: 261
    -- upvalues: networkFailure (val), getProductInfo (val), getRobloxProductInfo (val), getPlayerName (val)
    -- upvalues: getAssetBundles (val), createFavoriteForAsset (val), createFavoriteForBundle (val)
    -- upvalues: deleteFavoriteForAsset (val), deleteFavoriteForBundle (val), getAssetFavoriteCount (val)
    -- upvalues: getBundleFavoriteCount (val), getFavoriteForAsset (val), getFavoriteForBundle (val)
    -- upvalues: getEconomyProductInfo (val), getModelFromUserId (val), getVersionInfo (val)
    -- upvalues: getExperiencePlayability (val), getExperienceInfo (val), getItemDetails (val)
    -- upvalues: getBatchItemDetails (val)
    local v1 = if not a1 then
        {
            getProductInfo = a2 and getProductInfo or getRobloxProductInfo,
            getPlayerName = getPlayerName,
            getAssetBundles = getAssetBundles,
            createFavoriteForAsset = createFavoriteForAsset,
            createFavoriteForBundle = createFavoriteForBundle,
            deleteFavoriteForAsset = deleteFavoriteForAsset,
            deleteFavoriteForBundle = deleteFavoriteForBundle,
            getAssetFavoriteCount = getAssetFavoriteCount,
            getBundleFavoriteCount = getBundleFavoriteCount,
            getFavoriteForAsset = getFavoriteForAsset,
            getFavoriteForBundle = getFavoriteForBundle,
            getEconomyProductInfo = getEconomyProductInfo,
            getModelFromUserId = getModelFromUserId,
            getVersionInfo = getVersionInfo,
            getExperiencePlayability = getExperiencePlayability,
            getExperienceInfo = getExperienceInfo,
            getItemDetails = getItemDetails,
            getBatchItemDetails = getBatchItemDetails,
        }
    else
        {
            getProductInfo = networkFailure,
            getPlayerName = networkFailure,
            getAssetBundles = networkFailure,
            createFavoriteForAsset = networkFailure,
            createFavoriteForBundle = networkFailure,
            deleteFavoriteForAsset = networkFailure,
            deleteFavoriteForBundle = networkFailure,
            getAssetFavoriteCount = networkFailure,
            getBundleFavoriteCount = networkFailure,
            getFavoriteForAsset = networkFailure,
            getFavoriteForBundle = networkFailure,
            getEconomyProductInfo = networkFailure,
            getModelFromUserId = networkFailure,
            getVersionInfo = networkFailure,
            getExperiencePlayability = networkFailure,
            getExperienceInfo = networkFailure,
            getItemDetails = networkFailure,
            getBatchItemDetails = networkFailure,
        }
    local v2 = {
        __tostring = function() -- Line: 309
            return "MockService(Network)"
        end,
    }

    setmetatable(v1, v2)

    return v1
end

function v1.GetMockAssetData() -- Line: 317; upvalues: u19 (val)
    return u19
end

function v1.GetMockHumanoidDescription() -- Line: 321; upvalues: HumanoidDescription (val)
    return HumanoidDescription
end

function v1.GetMockHumanoidDescriptionEmpty() -- Line: 325; upvalues: HumanoidDescription_3 (val)
    return HumanoidDescription_3
end

function v1.GetMockPlayerName() -- Line: 329
    return "TEST"
end

function v1.GetMockAssetBundlesData() -- Line: 333; upvalues: u26 (val)
    return u26
end

function v1.GetMockFavoriteCount() -- Line: 337
    return 120
end

function v1.GetFavoriteModelId() -- Line: 341
    return "GetFavoriteModel"
end

function v1.GetProductInfo() -- Line: 345; upvalues: u66 (val)
    return u66
end

function v1.GetEconomyProductInfo() -- Line: 349; upvalues: u69 (val)
    return u69
end

function v1.GetMockHumanoidDescriptionEmotes() -- Line: 353; upvalues: HumanoidDescription_2 (val)
    return HumanoidDescription_2
end

function v1.GetVersionInfo() -- Line: 357; upvalues: u77 (val)
    return u77
end

function v1.GetExperiencePlayability() -- Line: 361; upvalues: u70 (val)
    return {u70}
end

function v1.GetExperienceInfo() -- Line: 365; upvalues: u72 (val)
    return {data = {u72}}
end

return v1