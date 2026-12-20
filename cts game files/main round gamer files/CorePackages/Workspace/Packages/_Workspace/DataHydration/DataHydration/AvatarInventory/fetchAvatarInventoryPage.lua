-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.AvatarInventory.fetchAvatarInventoryPage
-- Decompile time: 5.92 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpService = game:GetService("HttpService")
local AvatarExperienceModel = require(Parent.AvatarExperienceModel)
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)

require(script.Parent.AvatarInventoryStoreTypes)

local InventoryOutfitTypeToInventoryTypeId = AvatarExperienceModel.Constants.InventoryOutfitTypeToInventoryTypeId

local function parseAvatarInventoryResponse(a1) -- Line: 33
    local avatarInventoryItems_2 = if typeof(a1) ~= "table" then
        {}
    else
        if typeof(a1.avatarInventoryItems) ~= "table" then {} else a1.avatarInventoryItems
    local nextPageToken = if typeof(a1) ~= "table" then nil else a1.nextPageToken
    local v1 = {items = avatarInventoryItems_2}
    v1.nextPageToken = if typeof(nextPageToken) ~= "string" then
        nil
    else
        if nextPageToken == "" then nil else nextPageToken

    return v1
end

local function buildQueryString(a1, a2)
    -- Line: 45
    -- upvalues: HttpService (val), InventoryOutfitTypeToInventoryTypeId (val), Http (val)
    -- types: a2: string?
    local v1, v2, v3
    local u69 = {}
    u69.pageLimit = a1.pageLimit or 25
    u69.sortOption = a1.sortOption or "recentAdded"
    u69.pageToken = if not a2 then nil else HttpService:UrlEncode(a2)
    local u95 = 0

    local function addCategory(a1, a2) -- Line: 53; upvalues: u69 (val), u95 (ref); types: a1: string, a2: number
        local v1 = u95
        u69[("itemCategories[%*].itemType"):format(v1)] = a1
        v1 = u95
        u69[("itemCategories[%*].itemSubType"):format(v1)] = a2
        u95 = u95 + 1
    end

    for i, j in a1.assetTypeIds or {} do
        u69[(("itemCategories[%*].itemType"):format(u95))] = "asset"
        v2 = u95
        u69[("itemCategories[%*].itemSubType"):format(v2)] = j
        u95 = u95 + 1
    end

    local v4 = a1.outfitInventoryTypes or {}
    local v5 = nil
    local v6 = nil

    for k, n in v4, v5, v6 do
        v1 = InventoryOutfitTypeToInventoryTypeId[n]

        if v1 == nil then
            error((("AvatarInventory: unknown outfit inventory type %*"):format(n)))
        end

        u69[(("itemCategories[%*].itemType"):format(u95))] = "outfit"
        v3 = u95
        u69[("itemCategories[%*].itemSubType"):format(v3)] = v1
        u95 = u95 + 1
    end

    return (Http.Url:makeQueryString(u69))
end

return function(a1, a2, a3)
    -- Line: 75
    -- upvalues: Http (val), HttpClient (val), buildQueryString (val), parseAvatarInventoryResponse (val)
    -- types: a2: string?, a3: table?
    local v1 = a3 or {}
    return HttpClient.asPromise(
        (HttpClient.fetch({
            method = "GET",
            analyticsKey = "avatar.avatar-inventory.get",
            network = v1.network,
            url = ("%*/v1/avatar-inventory?%*"):format(string.gsub(v1.baseUrl or Http.Url.AVATAR_URL, "/$", ""), (buildQueryString(a1, a2))),
            decode = parseAvatarInventoryResponse,
        }))
    )
end