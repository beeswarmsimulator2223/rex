-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Requests.fetchShareLink
-- Decompile time: 1.87 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)
local MomentsTypes = require(Parent.MomentsTypes)

require(DataHydration.Moments.MomentsStoreTypes)

local u27 = Http.Url.APIS_URL .. "deeplinks/v2/get-or-create-static"
local ShareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType

local function decodeShareLink(a1) -- Line: 30; types: a1: table
    if a1.link and type(a1.link) == "string" then
        return a1.link
    end

    return nil
end

return function(a1, a2)
    -- Line: 38
    -- upvalues: ShareLinkTargetIdType (val), HttpClient (val), u27 (val), HttpService (val), decodeShareLink (val)
    -- types: a1: table
    local v1 = {momentId = a1.momentId}
    local feedItemId = a1.feedItemId
    local v2 = false

    if feedItemId ~= nil then
        v2 = feedItemId ~= ""
    end

    assert(v2, "feedItemId is required to create a Moments share link")

    v1.targetIdType = ShareLinkTargetIdType.FeedItemId

    return HttpClient.fetch({
        method = "POST",
        analyticsKey = "moments.get-or-create-static-share-link",
        url = u27,
        body = {
            linkType = 6,
            linkPreviewAssetId = 0,
            targetId = feedItemId,
            linkPreviewTitle = a1.title,
            linkPreviewDescription = a1.description or "",
            customData = HttpService:JSONEncode(v1),
        },
        network = a2,
        decode = decodeShareLink,
    })
end