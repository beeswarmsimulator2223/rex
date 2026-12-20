-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Share.shareMomentFromDeepLink
-- Decompile time: 13.63 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsTypes = require(Parent.MomentsTypes)
local copyMomentShareLink = require(script.Parent.copyMomentShareLink)
local fetchMomentsByIds = require(Moments.Stores.GetMomentsStore.fetchMomentsByIds)
local GetShareCountsStore = require(Moments.Stores.GetShareCountsStore)
local GetToastStore = require(Moments.Stores.GetToastStore)
local getLocalUserId = require(Moments.Utils.getLocalUserId)
local FFlagMomentsLinkCopiedOnce = require(Moments.Flags.FFlagMomentsLinkCopiedOnce)
local FFlagMomentsLinkCopiedOnlyWhenCopied = require(Moments.Flags.FFlagMomentsLinkCopiedOnlyWhenCopied)
local FFlagMomentsPostOutcomeShareAnalytics = require(Moments.Flags.FFlagMomentsPostOutcomeShareAnalytics)
local MomentStatus = MomentsTypes.Enums.MomentStatus
local ShareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType
local u47 = {
    shareLinkTitle = "Feature.Moments.Label.ShareLinkTitle",
    linkCopied = "Feature.Moments.Label.LinkCopied",
    linkCopyFailed = "Feature.Moments.Label.LinkCopyFailed",
}

local function findShareableMoment(a1)
    -- Line: 47
    -- upvalues: getLocalUserId (val), fetchMomentsByIds (val), ShareLinkTargetIdType (val), MomentStatus (val)
    -- types: a1: string
    local v1 = getLocalUserId()

    if v1 == nil then
        return nil
    end

    local success, err = pcall(function()
        -- Line: 54
        -- upvalues: fetchMomentsByIds (upval), a1 (val), ShareLinkTargetIdType (upval)
        return fetchMomentsByIds(
            {a1},
            ShareLinkTargetIdType.FeedItemId
        ):expect()
    end)

    if success and type(err) == "table" and type(err.moments) == "table" then
        local recommendationMetadata

        for i, j in err.moments do
            recommendationMetadata = j.recommendationMetadata

            if recommendationMetadata ~= nil
                and type(recommendationMetadata.feedItemId) == "string"
                and string.lower(recommendationMetadata.feedItemId) == a1
                and j.creatorId == v1
                and j.isModerated ~= true
                and j.status ~= MomentStatus.Deleted then
                return j
            end
        end

        return nil
    end

    return nil
end

local function findShareableMomentWithReason(a1)
    -- Line: 77
    -- upvalues: getLocalUserId (val), fetchMomentsByIds (val), ShareLinkTargetIdType (val), MomentStatus (val)
    -- types: a1: string
    local v1 = getLocalUserId()

    if v1 == nil then
        return nil, "signed_out"
    end

    local success, err = pcall(function()
        -- Line: 83
        -- upvalues: fetchMomentsByIds (upval), a1 (val), ShareLinkTargetIdType (upval)
        return fetchMomentsByIds(
            {a1},
            ShareLinkTargetIdType.FeedItemId
        ):expect()
    end)

    if success and type(err) == "table" and type(err.moments) == "table" then
        local recommendationMetadata, v2
        local v3 = nil
        local v4 = nil
        local v5 = nil

        for i, j in err.moments, v4, v5 do
            recommendationMetadata = j.recommendationMetadata

            if recommendationMetadata ~= nil
                and type(recommendationMetadata.feedItemId) == "string"
                and string.lower(recommendationMetadata.feedItemId) == a1 then
                if (if j.creatorId == v1 then
                    if j.isModerated ~= true then
                        if j.status ~= MomentStatus.Deleted then nil else "deleted"
                    else
                        "moderated"
                else
                    "not_own")
                    == nil then
                    return j, nil
                end

                v3 = v3 or v2
            end
        end

        return nil, v3 or "not_found"
    end

    return nil, "moment_fetch_failed"
end

local function logShareResult(a1, a2, a3, a4, a5)
    -- Line: 112
    -- upvalues: Parent (val)
    -- types: a1: table, a2: string, a3: string?, a4: string?, a5: string?
    local Analytics = require(Parent.MomentsCommon).Analytics
    Analytics.fireAnalyticsEvent(
        Analytics.EventNames.MomentPostOutcomeShareResult,
        {
            status = a2,
            error = a3,
            feedItemId = a4,
            momentId = a5,
            notificationSurface = a1.surface,
            notificationId = a1.notificationId,
            correlationId = a1.correlationId,
            shareUniverseId = a1.universeId,
        }
    )
end

local function dismissMomentsTabLinkCopied() -- Line: 134; upvalues: GetToastStore (val)
    local v1 = GetToastStore(false)

    for i, j in v1.getToasts(false) do
        if j.data.replaceKey == "MomentsLinkCopied" then
            v1.dismissToast(j.id)
        end
    end
end

return function(a1)
    -- Line: 143
    -- upvalues: u47 (val), FFlagMomentsPostOutcomeShareAnalytics (val), logShareResult (val)
    -- upvalues: findShareableMomentWithReason (val), findShareableMoment (val), copyMomentShareLink (val)
    -- upvalues: GetShareCountsStore (val), FFlagMomentsLinkCopiedOnlyWhenCopied (val), FFlagMomentsLinkCopiedOnce (val)
    -- upvalues: dismissMomentsTabLinkCopied (val)
    -- types: a1: table
    task.spawn(function()
        -- Line: 144
        -- upvalues: a1 (val), u47 (upval), FFlagMomentsPostOutcomeShareAnalytics (upval), logShareResult (upval)
        -- upvalues: findShareableMomentWithReason (upval), findShareableMoment (upval), copyMomentShareLink (upval)
        -- upvalues: GetShareCountsStore (upval), FFlagMomentsLinkCopiedOnlyWhenCopied (upval)
        -- upvalues: FFlagMomentsLinkCopiedOnce (upval), dismissMomentsTabLinkCopied (upval)
        local function notifyFailure() -- Line: 145; upvalues: a1 (upval)
            a1.showAppToast(a1.localize("Feature.Moments.Label.LinkCopyFailed"), false)
        end

        local feedItemId = a1.feedItemId

        if feedItemId ~= nil and feedItemId ~= "" then
            local v1, v2, v3
            local v4 = string.lower(feedItemId)
            local v5 = nil

            if not FFlagMomentsPostOutcomeShareAnalytics then
                v1 = findShareableMoment(v4)
            else
                v2, v3 = findShareableMomentWithReason(v4)
                v1 = v2
                v5 = v3
            end

            if v1 == nil then
                a1.showAppToast(a1.localize(u47.linkCopyFailed), false)

                if FFlagMomentsPostOutcomeShareAnalytics then
                    v2 = if v5 == "signed_out" then
                        "Failed"
                    else
                        if v5 ~= "moment_fetch_failed" then "NotShareable" else "Failed"
                    logShareResult(a1, v2, v5)
                end

                return
            end

            v2 = copyMomentShareLink
            v3 = {
                momentId = v1.momentId,
                feedItemId = v4,
                description = v1.metadata.description,
                title = a1.localize("Feature.Moments.Label.ShareLinkTitle"),
            }
            v2 = v2(v3)

            if v2 == "Failed" then
                a1.showAppToast(a1.localize(u47.linkCopyFailed), false)

                if FFlagMomentsPostOutcomeShareAnalytics then
                    logShareResult(a1, "Failed", "share_link_failed", v4, v1.momentId)
                end

                return
            end

            GetShareCountsStore(false).markShared(v1.momentId)

            if not FFlagMomentsLinkCopiedOnlyWhenCopied or v2 == "Copied" then
                if FFlagMomentsLinkCopiedOnce then
                    dismissMomentsTabLinkCopied()
                end

                a1.showAppToast(a1.localize("Feature.Moments.Label.LinkCopied"), FFlagMomentsLinkCopiedOnce)
            end

            if FFlagMomentsPostOutcomeShareAnalytics then
                v3 = logShareResult
                local v6 = if v2 ~= "Copied" then "ShareSheetRequested" else "CopyRequested"

                v3(a1, v6, nil, v4, v1.momentId)
            end

            return
        end

        a1.showAppToast(a1.localize(u47.linkCopyFailed), false)

        if FFlagMomentsPostOutcomeShareAnalytics then
            logShareResult(a1, "Failed", "missing_feed_item_id")
        end
    end)
end