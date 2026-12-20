-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.createExperienceShareLink
-- Decompile time: 2.41 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local HttpService = game:GetService("HttpService")
local HttpClient = require(Parent.HttpClient)
local UrlBase = (require(Parent.UrlBuilder)).UrlBase
local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise
local u22 = UrlBase.APIS .. "/sharelinks/v1/get-or-create-link"

local function decodeShareLink(a1) -- Line: 37; types: a1: table
    if type(a1) == "table" and type(a1.shortUrl) == "string" then
        return a1.shortUrl
    end

    return nil
end

return function(a1, a2)
    -- Line: 45
    -- upvalues: fetch (val), u22 (val), HttpService (val), decodeShareLink (val), asPromise (val)
    -- types: a1: number, a2: boolean?
    return asPromise(
        (fetch({
            method = "POST",
            analyticsKey = "build-experience.create-private-share-link",
            url = u22,
            body = {
                linkType = "ExperienceDetails",
                data = HttpService:JSONEncode({universeId = tostring(a1)}),
            },
            decode = decodeShareLink,
            retry = a2,
        }))
    )
end