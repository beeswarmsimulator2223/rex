-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.WebApi.postCreateOutfit
-- Decompile time: 2.60 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)
local FFlagAXAvatarWorkshopDecodeStringOutfitId = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopDecodeStringOutfitId)

require(AvatarWorkshop.Utils.createOutfitRequestFromAvatarState)

local u25 = ("%*v4/outfits/create"):format(Http.Url.AVATAR_URL)

local function decodeOutfitId(a1) -- Line: 20; types: a1: table?
    local id = if not a1 then nil else a1.id

    if typeof(id) == "number" then
        return id
    end

    return nil
end

local function decodeOutfitIdFromString(a1) -- Line: 29
    if typeof(a1) ~= "table" then
        return nil
    end

    local id = a1.id

    if typeof(id) ~= "string" then
        local id_2 = if not a1 then nil else a1.id

        if typeof(id_2) == "number" then
            return id_2
        end

        return nil
    end

    local v1 = if not string.match(id, "^%d+$") then nil else tonumber(id)

    if v1 and v1 < 9007199254740992 then
        return v1
    end

    return nil
end

return function(a1, a2)
    -- Line: 42
    -- upvalues: HttpClient (val), u25 (val), FFlagAXAvatarWorkshopDecodeStringOutfitId (val)
    -- upvalues: decodeOutfitIdFromString (val), decodeOutfitId (val)
    return HttpClient.asPromise(
        HttpClient.fetch({
            method = "POST",
            legacy = true,
            analyticsKey = "avatar.outfits.create.post",
            retry = false,
            network = a2,
            url = u25,
            body = a1,
            decode = if not FFlagAXAvatarWorkshopDecodeStringOutfitId then decodeOutfitId else decodeOutfitIdFromString,
        })
    )
end