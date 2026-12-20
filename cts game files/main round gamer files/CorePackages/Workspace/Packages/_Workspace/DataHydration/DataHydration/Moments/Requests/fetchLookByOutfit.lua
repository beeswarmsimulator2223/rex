-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Requests.fetchLookByOutfit
-- Decompile time: 5.50 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("DataHydration").Parent
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)
local Promise = require(Parent.Promise)
local FFlagMomentsRenderAvatarPostsInFeed = require(Parent.SharedFlags).FFlagMomentsRenderAvatarPostsInFeed

local function nonEmptyString(a1) -- Line: 76
    if type(a1) == "string" and a1 ~= "" then
        return a1
    end

    return nil
end

local function normalizeLookByOutfit(a1) -- Line: 89; upvalues: FFlagMomentsRenderAvatarPostsInFeed (val)
    local v1

    if type(a1) ~= "table" then
        return nil, (("Type table required, got %*."):format((type(a1))))
    end

    if type(a1.look) ~= "table" then
        return {}, "look normalization failed with: \"look\" is absent or not a table"
    end

    local look_2 = a1.look
    local lookId = look_2.lookId

    if type(lookId) ~= "string" then
        return nil, "look normalization failed with: required field \"lookId\" is absent or not a string"
    end

    if not FFlagMomentsRenderAvatarPostsInFeed then
        local v2 = {lookId = lookId}
        v2.outfitId = if type(look_2.outfitId) ~= "number" then nil else look_2.outfitId
        local name_2 = look_2.name
        v2.name = if type(name_2) ~= "string" then nil else if name_2 == "" then nil else name_2
        local description_2 = look_2.description
        v2.description = if type(description_2) ~= "string" then
            nil
        else
            if description_2 == "" then nil else description_2
        v2.totalPrice = if type(look_2.totalPrice) ~= "number" then nil else look_2.totalPrice
        v2.itemCount = if type(look_2.items) ~= "table" then 0 else #look_2.items
        v1 = v2
    else
        v1 = table.clone(look_2)
        v1.lookId = lookId
        v1.outfitId = if type(look_2.outfitId) ~= "number" then nil else look_2.outfitId
        local name = look_2.name
        v1.name = if type(name) ~= "string" then nil else if name == "" then nil else name
        local description = look_2.description
        v1.description = if type(description) ~= "string" then
            nil
        else
            if description == "" then nil else description
        v1.totalPrice = if type(look_2.totalPrice) ~= "number" then nil else look_2.totalPrice
        v1.items = if type(look_2.items) ~= "table" then {} else look_2.items
        v1.itemCount = #v1.items
    end

    return {look = v1}, nil
end

local function isLookNotFound(a1) -- Line: 130; upvalues: HttpService (val)
    if type(a1) ~= "table" or a1.responseCode ~= 400 then
        return false
    end

    local responseBody = nil
    local response = a1.response

    if type(response) == "table" then
        responseBody = response.responseBody
    elseif type(a1.errorMessage) == "string" then
        local v1
        _, v1 = string.find(a1.errorMessage, "^http %d+: ")

        if v1 then
            responseBody = string.sub(a1.errorMessage, v1 + 1)
        end
    end

    if type(responseBody) == "string" then
        local success, err = pcall(HttpService.JSONDecode, HttpService, responseBody)
        responseBody = if not success then nil else err
    end

    local v2 = false

    if type(responseBody) == "table" then
        v2 = responseBody.errorCode == 98
    end

    return v2
end

return function(a1, a2)
    -- Line: 161
    -- upvalues: Http (val), HttpClient (val), normalizeLookByOutfit (val), isLookNotFound (val), Promise (val)
    -- types: a1: number, a2: table?
    local v1 = a2 or {}
    return (HttpClient.asPromise(
        (HttpClient.fetch({
            method = "GET",
            analyticsKey = "look-api.get-by-outfit",
            network = v1.network,
            url = (v1.baseUrl or Http.Url.APIS_URL)
                .. "look-api/v2/looks/by-outfit/" .. tostring(a1),
            decode = function(a1) -- Line: 170; upvalues: normalizeLookByOutfit (upval)
                return (normalizeLookByOutfit(a1)) or {}
            end,
        }))
    )):catch(function(a1) -- Line: 176; upvalues: isLookNotFound (upval), Promise (upval)
        if isLookNotFound(a1) then
            return {}
        end

        return Promise.reject(a1)
    end)
end