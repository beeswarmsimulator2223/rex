-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Utils.RobloxUrlUtils.classifyShareLinkV2
-- Decompile time: 5.72 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local HttpService = game:GetService("HttpService")
local MomentsTypes = require(Parent.MomentsTypes)

require(Parent.ShareLinksNetworking)

local ShareLinkClassification = require(script.Parent.ShareLinkClassification)
local ShareLinkV2Enums = require(script.Parent.ShareLinkV2Enums)
local FFlagAppChatPlusReferralAssetCard = require(AppChat.Flags.FFlagAppChatPlusReferralAssetCard)
local FFlagAppChatGenericShareLinkCard = require(AppChat.Flags.FFlagAppChatGenericShareLinkCard)
local FFlagAppChatGenericShareLinkPreview = require(AppChat.Flags.FFlagAppChatGenericShareLinkPreview)
local ShareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType

local function getTargetIdType(a1)
    -- Line: 21
    -- upvalues: HttpService (val), ShareLinkTargetIdType (val)
    -- types: a1: string
    if a1 == "" then
        return nil
    end

    local success, err = pcall(HttpService.JSONDecode, HttpService, a1)

    if success
        and type(err) == "table"
        and err.targetIdType == ShareLinkTargetIdType.FeedItemId then
        return ShareLinkTargetIdType.FeedItemId
    end

    return nil
end

local function readNonEmptyString(a1) -- Line: 38
    if type(a1) == "string" and a1 ~= "" then
        return a1
    end

    return nil
end

local function readAssetId(a1) -- Line: 42
    if type(a1) == "number" and not (a1 <= 0) and math.floor(a1) == a1 then
        return a1
    end

    return nil
end

local function readLinkPreview(a1) -- Line: 50
    if type(a1) ~= "table" then
        return nil
    end

    local title = a1.title
    local v1 = if type(title) ~= "string" then nil else if title == "" then nil else title
    local description = a1.description
    local v2 = if type(description) ~= "string" then
        nil
    else
        if description == "" then nil else description

    if v1 == nil and v2 == nil then
        return nil
    end

    local v3 = {title = v1, description = v2}
    local assetId = a1.assetId
    v3.assetId = if type(assetId) ~= "number" then
        nil
    else
        if assetId <= 0 then nil else if math.floor(assetId) == assetId then assetId else nil

    return v3
end

return function(a1)
    -- Line: 67
    -- upvalues: ShareLinkV2Enums (val), ShareLinkClassification (val), FFlagAppChatGenericShareLinkCard (val)
    -- upvalues: HttpService (val), ShareLinkTargetIdType (val), FFlagAppChatPlusReferralAssetCard (val)
    -- upvalues: FFlagAppChatGenericShareLinkPreview (val), readLinkPreview (val)
    local FeedItemId

    if a1.status ~= ShareLinkV2Enums.Status.Valid then
        return {
            type = ShareLinkClassification.Invalid,
            linkType = if not FFlagAppChatGenericShareLinkCard then nil else a1.linkType,
            status = if not FFlagAppChatGenericShareLinkCard then nil else a1.status,
        }
    end

    if a1.linkType ~= ShareLinkV2Enums.LinkType.Moments then
        if FFlagAppChatPlusReferralAssetCard and a1.linkType == ShareLinkV2Enums.LinkType.Referral then
            return {type = ShareLinkClassification.PlusReferral, referrerId = a1.targetId}
        end

        return {
            type = ShareLinkClassification.Unhandled,
            linkType = if not FFlagAppChatGenericShareLinkCard then nil else a1.linkType,
            preview = if not FFlagAppChatGenericShareLinkPreview then nil else readLinkPreview(a1.linkPreview),
        }
    end

    local v1 = {type = ShareLinkClassification.Moment, momentId = a1.targetId}
    local customData = a1.customData

    if customData ~= "" then
        local success, err = pcall(HttpService.JSONDecode, HttpService, customData)
        FeedItemId = if not success then
            nil
        else
            if type(err) ~= "table" then
                nil
            else
                if err.targetIdType ~= ShareLinkTargetIdType.FeedItemId then
                    nil
                else
                    ShareLinkTargetIdType.FeedItemId
    else
        FeedItemId = nil
    end

    v1.targetIdType = FeedItemId

    return v1
end