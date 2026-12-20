-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetShareLinkV2Store.Requests.fetchResolvedShareLink
-- Decompile time: 2.46 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)

require(Parent.ShareLinksNetworking)

local ShareLinkV2Enums = require(AppChat.Components.ChatConversation.Utils.RobloxUrlUtils.ShareLinkV2Enums)
local FFlagAppChatPlusReferralAssetCard = require(AppChat.Flags.FFlagAppChatPlusReferralAssetCard)
local FFlagAppChatGenericShareLinkCard = require(AppChat.Flags.FFlagAppChatGenericShareLinkCard)
local u33 = Http.Url.APIS_URL .. "deeplinks/v2/resolve"

local function decodeResolvedShareLink(a1)
    -- Line: 18
    -- upvalues: FFlagAppChatGenericShareLinkCard (val), ShareLinkV2Enums (val), FFlagAppChatPlusReferralAssetCard (val)
    if FFlagAppChatGenericShareLinkCard
        and type(a1) == "table"
        and a1.targetId == nil
        and a1.status ~= ShareLinkV2Enums.Status.Valid then
        a1.targetId = ""
    end

    if type(a1) ~= "table"
        or type(a1.linkType) ~= "string"
        or type(a1.targetId) ~= "string"
        or type(a1.status) ~= "string" then
        error("Malformed deeplinks/v2/resolve response")
    end

    if not FFlagAppChatPlusReferralAssetCard and not FFlagAppChatGenericShareLinkCard then
        if type(a1.customData) ~= "string" then
            error("Malformed deeplinks/v2/resolve response")
        end

        return a1
    end

    if a1.customData ~= nil and type(a1.customData) ~= "string" then
        error("Malformed deeplinks/v2/resolve response")
    end

    a1.customData = a1.customData or ""

    return a1
end

return function(a1, a2)
    -- Line: 51
    -- upvalues: HttpClient (val), u33 (val), decodeResolvedShareLink (val)
    -- types: a1: string
    return HttpClient.fetch({
        method = "POST",
        analyticsKey = "app-chat.resolve-share-link-v2",
        url = u33,
        body = {linkId = a1},
        network = a2,
        decode = decodeResolvedShareLink,
    })
end