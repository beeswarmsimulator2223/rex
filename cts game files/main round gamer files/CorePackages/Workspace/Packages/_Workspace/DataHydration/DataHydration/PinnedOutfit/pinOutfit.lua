-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PinnedOutfit.pinOutfit
-- Decompile time: 1.37 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)

local function decodeNothing() -- Line: 16
    return nil
end

return function(a1, a2, a3)
    -- Line: 21
    -- upvalues: Http (val), HttpClient (val), decodeNothing (val)
    -- types: a1: string, a2: string, a3: table?
    local v1 = a3 or {}
    return HttpClient.asPromise(
        (HttpClient.fetch({
            method = "PUT",
            analyticsKey = "avatar.pinned-outfit.pin",
            network = v1.network,
            url = ("%*/v4/outfits/pin"):format((string.gsub(v1.baseUrl or Http.Url.AVATAR_URL, "/$", ""))),
            body = {universeId = a1, outfitId = a2},
            decode = decodeNothing,
        }))
    )
end