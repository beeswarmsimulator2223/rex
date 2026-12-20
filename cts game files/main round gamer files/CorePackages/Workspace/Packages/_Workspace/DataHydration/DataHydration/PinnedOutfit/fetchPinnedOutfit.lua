-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PinnedOutfit.fetchPinnedOutfit
-- Decompile time: 2.00 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)

require(script.Parent.PinnedOutfitStoreTypes)

local function parsePinnedOutfitResponse(a1) -- Line: 32
    if typeof(a1) ~= "table" then
        error("PinnedOutfit: the pinned outfit response isn't an object")
    end

    local pinned_outfit = a1.pinned_outfit

    if pinned_outfit == nil then
        return {}
    end

    local outfitModel = if typeof(pinned_outfit) ~= "table" then nil else pinned_outfit.outfitModel
    local id = if typeof(outfitModel) ~= "table" then nil else outfitModel.id

    if id == nil or id == "" then
        error("PinnedOutfit: the pinned outfit response has no outfit id")
    end

    return {outfitId = tostring(id)}
end

return function(a1, a2)
    -- Line: 48
    -- upvalues: Http (val), HttpClient (val), parsePinnedOutfitResponse (val)
    -- types: a1: string, a2: table?
    local v1 = a2 or {}
    return HttpClient.asPromise(
        (HttpClient.fetch({
            method = "GET",
            analyticsKey = "avatar.pinned-outfit.get",
            network = v1.network,
            url = ("%*/v4/outfits/pinned-outfit?universeId=%*"):format(string.gsub(v1.baseUrl or Http.Url.AVATAR_URL, "/$", ""), a1),
            decode = parsePinnedOutfitResponse,
        }))
    )
end