-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.PostOutcome.dispatchPostOutcome
-- Decompile time: 18.52 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.DataHydration.MomentsStoreTypes)

local SharedFlags = require(Parent.SharedFlags)
local MomentsGetMomentsUserStore = require(Parent.DataHydration.MomentsGetMomentsUserStore)
local GetPostStatusCardStore = require(Moments.Stores.GetPostStatusCardStore)

require(Moments.Stores.GetPostStatusCardStore.createPostStatusCardStore)

local postLifecycleSubscription = require(Moments.Upload.postLifecycleSubscription)
local findOutcomeMoment = require(script.Parent.findOutcomeMoment)

require(script.Parent.sendrPostOutcomeToast)

local u47 = require(Parent.Loggers).Logger:new("Moments.Upload")
local FFlagMomentsHidePostOutcomeToast = SharedFlags.FFlagMomentsHidePostOutcomeToast
local FFlagMomentsPostFeedbackResultCards = SharedFlags.FFlagMomentsPostFeedbackResultCards
local FFlagMomentsPostFeedbackFeedStatus = SharedFlags.FFlagMomentsPostFeedbackFeedStatus

if not FFlagMomentsPostFeedbackFeedStatus then
    FFlagMomentsPostFeedbackFeedStatus = SharedFlags.FFlagMomentsPostFeedbackProfilePill
end

local function logDecision(a1, a2, a3) -- Line: 41; upvalues: u47 (val); types: a1: table, a2: string, a3: string
    u47:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", a1.outcome.status, a2, a3, a1.record.moment.momentId, a1.outcome.correlationId, (tostring(a1.matchedByCorrelationId)))
end

local function hideToastFor(a1, a2) -- Line: 53; upvalues: u47 (val); types: a1: table, a2: string
    local v1, v2 = a1.hideToast()

    if not v1 then
        u47:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", a1.outcome.status, "shown", v2 or "not_hidden", a1.record.moment.momentId, a1.outcome.correlationId, (tostring(a1.matchedByCorrelationId)))
        return false
    end

    u47:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", a1.outcome.status, "hidden", a2, a1.record.moment.momentId, a1.outcome.correlationId, (tostring(a1.matchedByCorrelationId)))

    return true
end

local function recordOutcome(a1)
    -- Line: 63
    -- upvalues: SharedFlags (val), postLifecycleSubscription (val)
    -- types: a1: table
    if SharedFlags.FFlagMomentsPostFeedbackListener and a1.matchedByCorrelationId then
        postLifecycleSubscription.recordPostOutcome(a1.record.moment.momentId)
    end
end

local function getCurrentRecord(a1, a2)
    -- Line: 69
    -- upvalues: MomentsGetMomentsUserStore (val)
    -- types: a1: number, a2: string
    for i, j in MomentsGetMomentsUserStore(false).getPendingUserMoments(false)[a1] or {} do
        if j.moment.momentId == a2 then
            return j
        end
    end

    return nil
end

local function resolveFromOutcome(a1, a2)
    -- Line: 79
    -- upvalues: findOutcomeMoment (val), getCurrentRecord (val), MomentsGetMomentsUserStore (val), u47 (val)
    -- upvalues: FFlagMomentsPostFeedbackResultCards (val), GetPostStatusCardStore (val), SharedFlags (val)
    -- upvalues: postLifecycleSubscription (val)
    -- types: a1: table, a2: string
    local userId = a1.userId
    local momentId = a1.record.moment.momentId
    local v1 = findOutcomeMoment(a2, userId)
    local v2 = getCurrentRecord(userId, momentId)
    local v3 = false

    if v1 ~= nil then
        v3 = false

        if v2 ~= nil then
            v3 = false

            if v2.publishedMoment == nil then
                v3 = MomentsGetMomentsUserStore(false).resolvePendingUserMoment(userId, momentId, v1)
            end
        end
    end

    u47:debug("event=post_outcome_resolve momentId={} feedItemId={} found={} resolved={}", momentId, a2, tostring(v1 ~= nil), (tostring(v3)))

    if v3 and v1 ~= nil then
        MomentsGetMomentsUserStore(false).invalidateUser(userId)

        if FFlagMomentsPostFeedbackResultCards then
            local v4 = GetPostStatusCardStore(false)
            local v5 = v4.getCardFields(momentId)

            if v5 ~= nil then
                local v6 = table.clone(v5)
                v6.cardType = "Live"
                v6.publishedMoment = v1

                v4.add(v6)
            end
        end
    end

    if SharedFlags.FFlagMomentsPostFeedbackListener and a1.matchedByCorrelationId then
        postLifecycleSubscription.recordPostOutcome(a1.record.moment.momentId)
    end

    postLifecycleSubscription.wake(userId)
end

local function getEndingSkipReason(a1) -- Line: 158; upvalues: GetPostStatusCardStore (val); types: a1: table
    local record = a1.record

    if not a1.matchedByCorrelationId then
        return "uncertain_match"
    end

    if record.publishedMoment ~= nil then
        return "already_live"
    end

    if record.status == "Moderated" then
        return "already_moderated"
    end

    if GetPostStatusCardStore(false).isUploading(record.moment.momentId) then
        return "still_uploading"
    end

    return nil
end

local function makeEndingCard(a1, a2)
    -- Line: 172
    -- upvalues: FFlagMomentsPostFeedbackResultCards (val), GetPostStatusCardStore (val)
    -- types: a1: table
    local v1

    if not FFlagMomentsPostFeedbackResultCards then
        return nil
    end

    local momentId = a1.record.moment.momentId
    local v2 = GetPostStatusCardStore(false)

    if (if not v2.isAwaitingLiveCard(momentId) then nil else v2.getCardFields(momentId)) == nil then
        return nil
    end

    local v3 = table.clone(v1)
    v3.cardType = a2
    v3.publishedMoment = nil

    return v3
end

local function finishEnding(a1, a2, a3)
    -- Line: 189
    -- upvalues: GetPostStatusCardStore (val), u47 (val), SharedFlags (val), postLifecycleSubscription (val)
    -- types: a1: table, a3: string
    local v1 = GetPostStatusCardStore(false)

    if a2 == nil then
        v1.stopAwaitingLiveCard(a1.record.moment.momentId, nil)
        u47:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", a1.outcome.status, "shown", "ended_without_card", a1.record.moment.momentId, a1.outcome.correlationId, (tostring(a1.matchedByCorrelationId)))
    else
        local v2, v3 = a1.hideToast()

        if v2 then
            u47:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", a1.outcome.status, "hidden", a3, a1.record.moment.momentId, a1.outcome.correlationId, (tostring(a1.matchedByCorrelationId)))
        else
            u47:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", a1.outcome.status, "shown", v3 or "not_hidden", a1.record.moment.momentId, a1.outcome.correlationId, (tostring(a1.matchedByCorrelationId)))
        end

        v1.add(a2)
    end

    if SharedFlags.FFlagMomentsPostFeedbackListener and a1.matchedByCorrelationId then
        postLifecycleSubscription.recordPostOutcome(a1.record.moment.momentId)
    end

    postLifecycleSubscription.wake(a1.userId)
end

local u72 = {}

function u72.Success(a1)
    -- Line: 115
    -- upvalues: GetPostStatusCardStore (val), u47 (val), FFlagMomentsHidePostOutcomeToast (val)
    -- upvalues: resolveFromOutcome (val), SharedFlags (val), postLifecycleSubscription (val)
    -- types: a1: table
    local v1, v2
    local record = a1.record
    local momentId = record.moment.momentId
    local v3 = GetPostStatusCardStore(false)

    if v3.hasHadLiveCard(momentId) then
        v1, v2 = a1.hideToast()

        if not v1 then
            u47:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", a1.outcome.status, "shown", v2 or "not_hidden", a1.record.moment.momentId, a1.outcome.correlationId, (tostring(a1.matchedByCorrelationId)))
            return
        end

        u47:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", a1.outcome.status, "hidden", "live_card_shown", a1.record.moment.momentId, a1.outcome.correlationId, (tostring(a1.matchedByCorrelationId)))

        return
    end

    v1 = v3.isAwaitingLiveCard(momentId)

    if v1 then
        local v4, v5 = a1.hideToast()

        if v4 then
            u47:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", a1.outcome.status, "hidden", "live_card_coming", a1.record.moment.momentId, a1.outcome.correlationId, (tostring(a1.matchedByCorrelationId)))

            v2 = true
        else
            u47:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", a1.outcome.status, "shown", v5 or "not_hidden", a1.record.moment.momentId, a1.outcome.correlationId, (tostring(a1.matchedByCorrelationId)))

            v2 = false
        end

        if v2 and FFlagMomentsHidePostOutcomeToast and a1.matchedByCorrelationId then
            v3.markToastHiddenFor(momentId)
        end
    else
        u47:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", a1.outcome.status, "shown", "no_live_card_coming", a1.record.moment.momentId, a1.outcome.correlationId, (tostring(a1.matchedByCorrelationId)))
    end

    local feedItemId = a1.outcome.feedItemId

    if a1.matchedByCorrelationId
        and feedItemId ~= nil
        and record.publishedMoment == nil
        and record.status ~= "Moderated" then
        task.spawn(resolveFromOutcome, a1, feedItemId)
        return
    end

    if SharedFlags.FFlagMomentsPostFeedbackListener and a1.matchedByCorrelationId then
        postLifecycleSubscription.recordPostOutcome(a1.record.moment.momentId)
    end

    if v1
        or SharedFlags.FFlagMomentsPostFeedbackListener
            and record.publishedMoment == nil and record.status ~= "Moderated" then
        postLifecycleSubscription.wake(a1.userId)
    end
end

function u72.Moderated(a1)
    -- Line: 203
    -- upvalues: GetPostStatusCardStore (val), u47 (val), makeEndingCard (val), MomentsGetMomentsUserStore (val)
    -- upvalues: FFlagMomentsPostFeedbackFeedStatus (val), finishEnding (val)
    -- types: a1: table
    local record = a1.record
    local v1 = if a1.matchedByCorrelationId then
        if record.publishedMoment == nil then
            if record.status ~= "Moderated" then
                if not GetPostStatusCardStore(false).isUploading(record.moment.momentId) then
                    nil
                else
                    "still_uploading"
            else
                "already_moderated"
        else
            "already_live"
    else
        "uncertain_match"

    if v1 ~= nil then
        u47:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", a1.outcome.status, "shown", v1, a1.record.moment.momentId, a1.outcome.correlationId, (tostring(a1.matchedByCorrelationId)))
        return
    end

    local v2 = makeEndingCard(a1, "Moderated")
    local momentId_2 = a1.record.moment.momentId
    local v3 = MomentsGetMomentsUserStore(false)

    if not FFlagMomentsPostFeedbackFeedStatus then
        v3.removePendingUserMoment(a1.userId, momentId_2)
        finishEnding(a1, v2, "moderated_card")

        return
    end

    if not v3.setPendingUserMomentStatus(a1.userId, momentId_2, "Moderated") then
        u47:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", a1.outcome.status, "shown", "record_final", a1.record.moment.momentId, a1.outcome.correlationId, (tostring(a1.matchedByCorrelationId)))
        return
    end

    finishEnding(a1, v2, "moderated_card")
end

function u72.Failed(a1)
    -- Line: 221
    -- upvalues: GetPostStatusCardStore (val), u47 (val), makeEndingCard (val), MomentsGetMomentsUserStore (val)
    -- upvalues: finishEnding (val)
    -- types: a1: table
    local record = a1.record
    local v1 = if a1.matchedByCorrelationId then
        if record.publishedMoment == nil then
            if record.status ~= "Moderated" then
                if not GetPostStatusCardStore(false).isUploading(record.moment.momentId) then
                    nil
                else
                    "still_uploading"
            else
                "already_moderated"
        else
            "already_live"
    else
        "uncertain_match"

    if v1 ~= nil then
        u47:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", a1.outcome.status, "shown", v1, a1.record.moment.momentId, a1.outcome.correlationId, (tostring(a1.matchedByCorrelationId)))
        return
    end

    local v2 = makeEndingCard(a1, "UploadFailed")
    MomentsGetMomentsUserStore(false).removePendingUserMoment(a1.userId, a1.record.moment.momentId)
    finishEnding(a1, v2, "failed_card")
end

return function(a1)
    -- Line: 238
    -- upvalues: u72 (val), u47 (val), SharedFlags (val), GetPostStatusCardStore (val)
    -- types: a1: table
    local v1 = u72[a1.outcome.status]

    if v1 == nil then
        u47:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", a1.outcome.status, "shown", "unhandled_status", a1.record.moment.momentId, a1.outcome.correlationId, (tostring(a1.matchedByCorrelationId)))
        return
    end

    if SharedFlags.FFlagMomentsPostFeedbackListener
        and a1.shownElsewhere
        and a1.matchedByCorrelationId then
        local momentId_2 = a1.record.moment.momentId
        u47:debug("event=post_outcome_toast_seen_elsewhere card={} momentId={} correlationId={}", GetPostStatusCardStore(false).markToastSeenFor(momentId_2), momentId_2, a1.outcome.correlationId)
    end

    v1(a1)
end