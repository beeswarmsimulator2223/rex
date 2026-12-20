-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Hooks.useUploadHost
-- Decompile time: 51.98 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)
local MomentsTypes = require(Parent.MomentsTypes)
local React = require(Parent.React)
local useLocalization = Localization.Hooks.useLocalization
local MomentsCreation = require(Parent.MomentsCreation)
local SharedFlags = require(Parent.SharedFlags)
local MomentsGetMomentsUserStore = require(Parent.DataHydration.MomentsGetMomentsUserStore)
local publishMomentWithUpload = MomentsCreation.publishMomentWithUpload
local GetFFlagEnableMomentTextGeneration = MomentsCommon.Flags.GetFFlagEnableMomentTextGeneration
local GetFFlagMomentsUseUploadPostAsync = MomentsCommon.Flags.GetFFlagMomentsUseUploadPostAsync
local EventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = MomentsCommon.Analytics.fireAnalyticsEvent
local logMomentsLayerExposure = MomentsCommon.Utils.logMomentsLayerExposure
local generateMomentText = require(Moments.generateMomentText)
local momentGeneratedTextFeedback = require(Moments.Feedback.momentGeneratedTextFeedback)
local refreshOwnMomentsAfterPublish = require(Moments.Upload.refreshOwnMomentsAfterPublish)
local setPublishedMomentOnUploadStore = require(Moments.Upload.setPublishedMomentOnUploadStore)
local postLifecycleSubscription = require(Moments.Upload.postLifecycleSubscription)
local createPublishedPostResolver = require(Moments.Upload.createPublishedPostResolver)
local FFlagMomentsHydratePublishedFeedItem = require(Moments.Flags.FFlagMomentsHydratePublishedFeedItem)
local FFlagMomentsPostFeedbackIxpEnabled = require(Moments.Flags.FFlagMomentsPostFeedbackIxpEnabled)
local FStringMomentsPostFeedbackIxpLayer = require(Moments.Flags.FStringMomentsPostFeedbackIxpLayer)
local makePostFeedbackEventFields = require(Moments.Analytics.makePostFeedbackEventFields)
local FFlagMomentsPostFeedback = SharedFlags.FFlagMomentsPostFeedback
local FFlagMomentsRefreshOwnMomentsAfterPublish = SharedFlags.FFlagMomentsRefreshOwnMomentsAfterPublish
local FFlagMomentsOptimisticProfilePending = SharedFlags.FFlagMomentsOptimisticProfilePending
local FFlagMomentsRefreshProfileOnPostStatus = SharedFlags.FFlagMomentsRefreshProfileOnPostStatus
local FFlagMomentsResolvePublishedPostFeedItem = SharedFlags.FFlagMomentsResolvePublishedPostFeedItem
local FFlagMomentsHidePostStatusToast = SharedFlags.FFlagMomentsHidePostStatusToast
local FFlagMomentsPostFeedbackResultCards = SharedFlags.FFlagMomentsPostFeedbackResultCards
local FFlagMomentsPostFeedbackPostingSnackbar = SharedFlags.FFlagMomentsPostFeedbackPostingSnackbar
local FFlagMomentsPostFeedbackListener = SharedFlags.FFlagMomentsPostFeedbackListener

game:DefineFastInt("MomentsPendingMomentTtlSeconds", 300)
game:DefineFastInt("MomentsPendingCorrelatedMomentTtlSeconds", 720)

local GetUploadStore = require(Moments.Stores.GetUploadStore)
local GetPostStatusCardStore = require(Moments.Stores.GetPostStatusCardStore)

require(Moments.Stores.GetPostStatusCardStore.createPostStatusCardStore)

local GetToastStore = require(Moments.Stores.GetToastStore)
require(Moments.Stores.GetToastStore.createToastStore)

local isStudio = require(Parent.MomentsCommon.isStudio)
local getLocalUserId = require(Moments.Utils.getLocalUserId)
local usePostFeedbackStrings = require(Moments.Components.PostFeedback.usePostFeedbackStrings)
local u153 = require(Parent.Loggers).Logger:new("Moments.Upload")
local u154 = {
    publishingTitle = "Feature.Moments.Label.RodeoPublishingTitle",
    publishingBody = "Feature.Moments.Label.PublishingRodeoBody",
    publishedTitle = "Feature.Moments.Label.MomentPublishedTitle",
    publishedBody = "Feature.Moments.Label.MomentPublishedBody",
    failedTitle = "Feature.Moments.Label.MomentFailedToPostTitle",
    failedBody = "Feature.Moments.Label.MomentFailedToPostBody",
    removedTitle = "Feature.Moments.Title.MomentRemoved",
    removedBody = "Feature.Moments.Label.PostRemovedBody",
    uploadQuotaReachedBody = "Feature.Moments.Description.TooManyUploads",
    generateInProgressTitle = "Feature.Moments.Label.TextGenerateInProgressTitle",
    generateInProgressBody = "Feature.Moments.Label.TextGenerateInProgressBody",
    generatedTitle = "Feature.Moments.Label.TextGeneratedTitle",
    generatedBody = "Feature.Moments.Label.TextGeneratedBody",
    generateFailedTitle = "Feature.Moments.Label.TextGenerationFailedTitle",
    generateFailedBody = "Feature.Moments.Label.TextGenerationFailedBody",
    generateFilteredTitle = "Feature.Moments.Label.TextGenerationFilteredTitle",
    generateFilteredBody = "Feature.Moments.Label.TextGenerationFilteredBody",
    generateOverrideTitle = "Feature.Moments.Label.TextGenerateOverrideTitle",
    generateOverrideBody = "Feature.Moments.Label.TextGenerateOverrideBody",
}
local u156 = isStudio()
local MomentStatus = MomentsTypes.Enums.MomentStatus

local function makeUploadedMomentItem(a1, a2, a3, a4, a5)
    -- Line: 117
    -- upvalues: Players (val), MomentsCreation (val), MomentStatus (val)
    -- types: a1: number, a4: string, a5: number?
    local v1 = tostring(a1)
    local LocalPlayer = Players.LocalPlayer
    local v2 = {assetId = a1}
    v2.creatorId = if LocalPlayer == nil then 0 else LocalPlayer.UserId
    v2.metadata = {
        assetTotalDuration = if a2.CaptureType ~= Enum.CaptureType.Screenshot then
            if a5 == nil then a2.TimeLength else if not (a5 > 0) then a2.TimeLength else a5
        else
            MomentsCreation.Constants.ScreenshotMusicDuration,
        captureType = a2.CaptureType,
        description = a4,
        edits = a3,
        placeId = a2.SourcePlaceId,
        universeId = a2.SourceUniverseId,
    }
    v2.momentId = v1
    v2.recommendationMetadata = {}
    v2.status = MomentStatus.Public

    return v2
end

local function makePendingMomentItem(a1, a2, a3, a4)
    -- Line: 148
    -- upvalues: makeUploadedMomentItem (val), HttpService (val), MomentStatus (val)
    -- types: a3: string, a4: number?
    local v1 = makeUploadedMomentItem(0, a1, a2, a3, a4)
    v1.momentId = HttpService:GenerateGUID(false)
    v1.status = MomentStatus.Pending
    local success, err = pcall(Content.fromObject, a1)

    if success then
        v1.localContent = err
    end

    return v1
end

local function isPendingMomentModerated(a1, a2)
    -- Line: 165
    -- upvalues: MomentsGetMomentsUserStore (val)
    -- types: a1: number, a2: string
    local v1 = MomentsGetMomentsUserStore(false).getPendingUserMoments(false)[a1]

    if v1 == nil then
        return false
    end

    for i, j in v1 do
        if j.moment.momentId == a2 then
            return j.status == "Moderated"
        end
    end

    return false
end

local function isModerationFailure(a1) -- Line: 180
    local v1 = true

    if a1 ~= "Moderated" then
        v1 = a1 == tostring(Enum.UploadCaptureResult.CaptureModerated)
    end

    return v1
end

local function setPublishedPostOnUploadStore(a1, a2, a3, a4, a5)
    -- Line: 184
    -- upvalues: FFlagMomentsPostFeedbackListener (val), FFlagMomentsOptimisticProfilePending (val)
    -- types: a3: string?, a4: function?, a5: function?
    local v1 = a1.resolve(
        a3,
        if not FFlagMomentsPostFeedbackListener then
            nil
        else
            function() -- Line: 194; upvalues: a1 (val), a2 (val)
                if a1.isCurrent() then
                    a2.reset()
                end
            end
    )

    if a4 ~= nil and v1 ~= nil then
        a4(v1)
    end

    if a5 ~= nil and v1 == nil then
        a5()
    end

    if not a1.isCurrent() then
        return
    end

    if FFlagMomentsOptimisticProfilePending and a3 ~= nil then
        a2.reset()
        return
    end

    if v1 ~= nil then
        a2.setSuccess(v1)
        return
    end

    a2.reset()
end

local function makeUploadStore(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 228
    -- upvalues: FFlagMomentsResolvePublishedPostFeedItem (val), GetFFlagMomentsUseUploadPostAsync (val)
    -- upvalues: createPublishedPostResolver (val), GetToastStore (val), GetPostStatusCardStore (val)
    -- upvalues: isPendingMomentModerated (val), FFlagMomentsPostFeedbackListener (val)
    -- upvalues: FFlagMomentsRefreshProfileOnPostStatus (val), FFlagMomentsOptimisticProfilePending (val)
    -- upvalues: postLifecycleSubscription (val), getLocalUserId (val), makeUploadedMomentItem (val), HttpService (val)
    -- upvalues: MomentStatus (val), FFlagMomentsPostFeedbackIxpEnabled (val), logMomentsLayerExposure (val)
    -- upvalues: FStringMomentsPostFeedbackIxpLayer (val), FFlagMomentsPostFeedback (val)
    -- upvalues: MomentsGetMomentsUserStore (val), u153 (val), FFlagMomentsHidePostStatusToast (val)
    -- upvalues: FFlagMomentsPostFeedbackResultCards (val), setPublishedPostOnUploadStore (val)
    -- upvalues: FFlagMomentsHydratePublishedFeedItem (val), setPublishedMomentOnUploadStore (val)
    -- upvalues: FFlagMomentsRefreshOwnMomentsAfterPublish (val), refreshOwnMomentsAfterPublish (val)
    -- types: a4: string, a5: number?, a6: string?, a7: boolean?, a8: boolean?
    local u16 = if not FFlagMomentsResolvePublishedPostFeedItem
        or not GetFFlagMomentsUseUploadPostAsync() then
        nil
    else
        createPublishedPostResolver({
            captureType = a2.CaptureType,
            description = a4,
            edits = a3,
            placeId = a2.SourcePlaceId,
        })
    local u17 = nil
    local u18 = nil
    local u19 = nil
    local u20 = 0
    local u21 = nil
    local u22 = false

    local function makePostStatusCard(a1, a2_2, a3)
        -- Line: 256
        -- upvalues: u19 (ref), a2 (val), a6 (val), u20 (ref)
        -- types: a1: string
        return {
            id = a1,
            cardType = a2_2,
            localContent = u19,
            publishedMoment = a3,
            captureType = a2.CaptureType,
            creationSessionId = a6,
            localId = if a2.LocalId == nil then nil else tostring(a2.LocalId),
            startedAtClock = u20,
        }
    end

    local function dismissPostingSnackbar() -- Line: 275; upvalues: u21 (ref), GetToastStore (upval)
        if u21 ~= nil then
            GetToastStore(false).dismissToast(u21)

            u21 = nil
        end
    end

    local function addPostStatusCard(a1, a2_2)
        -- Line: 283
        -- upvalues: u17 (ref), GetPostStatusCardStore (upval), u19 (ref), a2 (val), a6 (val), u20 (ref), u21 (ref)
        -- upvalues: GetToastStore (upval)
        if u17 == nil then
            return
        end

        GetPostStatusCardStore(false).add({
            id = u17,
            cardType = a1,
            localContent = u19,
            publishedMoment = a2_2,
            captureType = a2.CaptureType,
            creationSessionId = a6,
            localId = if a2.LocalId == nil then nil else tostring(a2.LocalId),
            startedAtClock = u20,
        })

        if u21 ~= nil then
            GetToastStore(false).dismissToast(u21)

            u21 = nil
        end
    end

    local function stopAwaitingLiveCard()
        -- Line: 293
        -- upvalues: u17 (ref), u18 (ref), isPendingMomentModerated (upval), GetPostStatusCardStore (upval), u19 (ref)
        -- upvalues: a2 (val), a6 (val), u20 (ref), FFlagMomentsPostFeedbackListener (upval), u21 (ref)
        -- upvalues: GetToastStore (upval)
        local v1

        if u17 == nil then
            return
        end

        local v2 = false

        if u18 ~= nil then
            v2 = isPendingMomentModerated(u18, u17)
        end

        local v3 = GetPostStatusCardStore(false)
        local stopAwaitingLiveCard = v3.stopAwaitingLiveCard

        if not v2 then
            v1 = {
                cardType = "Live",
                id = u17,
                localContent = u19,
                captureType = a2.CaptureType,
                creationSessionId = a6,
            }
            v1.localId = if a2.LocalId == nil then nil else tostring(a2.LocalId)
            v1.startedAtClock = u20
        else
            v1 = nil
        end

        stopAwaitingLiveCard(u17, v1)

        if v3.hasHadLiveCard(u17) then
            if u21 ~= nil then
                GetToastStore(false).dismissToast(u21)

                u21 = nil
            end
        elseif FFlagMomentsPostFeedbackListener and v3.hasHadCard(u17) and u21 ~= nil then
            GetToastStore(false).dismissToast(u21)

            u21 = nil
        end
    end

    local v1 = {
        setUploading = if FFlagMomentsRefreshProfileOnPostStatus then
            function()
                -- Line: 314
                -- upvalues: FFlagMomentsRefreshProfileOnPostStatus (upval)
                -- upvalues: FFlagMomentsOptimisticProfilePending (upval), u16 (val), postLifecycleSubscription (upval)
                -- upvalues: a1 (val), u17 (ref), getLocalUserId (upval), a2 (val), a3 (val), a4 (val), a5 (val)
                -- upvalues: makeUploadedMomentItem (upval), HttpService (upval), MomentStatus (upval), u18 (ref)
                -- upvalues: FFlagMomentsPostFeedbackIxpEnabled (upval), a8 (val), logMomentsLayerExposure (upval)
                -- upvalues: FStringMomentsPostFeedbackIxpLayer (upval), FFlagMomentsPostFeedback (upval)
                -- upvalues: MomentsGetMomentsUserStore (upval), u153 (upval), u19 (ref), u20 (ref)
                -- upvalues: FFlagMomentsHidePostStatusToast (upval), FFlagMomentsPostFeedbackListener (upval), a7 (val)
                -- upvalues: GetPostStatusCardStore (upval)
                if FFlagMomentsRefreshProfileOnPostStatus
                    or FFlagMomentsOptimisticProfilePending and u16 ~= nil then
                    postLifecycleSubscription.subscribe()
                end

                if u16 ~= nil then
                    u16.captureSnapshot()
                end

                a1.setUploading()

                if FFlagMomentsOptimisticProfilePending and u16 ~= nil and u17 == nil then
                    local v1 = getLocalUserId()

                    if v1 ~= nil then
                        local v2 = makeUploadedMomentItem(0, a2, a3, a4, a5)
                        v2.momentId = HttpService:GenerateGUID(false)
                        v2.status = MomentStatus.Pending
                        local success, err = pcall(Content.fromObject, a2)

                        if success then
                            v2.localContent = err
                        end

                        u17 = v2.momentId
                        u18 = v1

                        if FFlagMomentsPostFeedbackIxpEnabled and a8 then
                            logMomentsLayerExposure(FStringMomentsPostFeedbackIxpLayer)
                        end

                        local v3 = if not FFlagMomentsPostFeedback then nil else os.clock()
                        MomentsGetMomentsUserStore(false).prependPendingUserMoment(v1, v2, v3)

                        if FFlagMomentsPostFeedback then
                            u153:debug("event=pending_moment_added momentId={}", v2.momentId)

                            u19 = v2.localContent
                            u20 = v3 or os.clock()
                        end

                        if FFlagMomentsHidePostStatusToast then
                            if a7 then
                                GetPostStatusCardStore(false).markUploading(v2.momentId)
                            end
                        elseif FFlagMomentsPostFeedbackListener and a7 then
                            GetPostStatusCardStore(false).markUploading(v2.momentId)
                        end
                    end
                end
            end
        else
            if u16 == nil then
                a1.setUploading
            else
                function()
                    -- Line: 314
                    -- upvalues: FFlagMomentsRefreshProfileOnPostStatus (upval)
                    -- upvalues: FFlagMomentsOptimisticProfilePending (upval), u16 (val)
                    -- upvalues: postLifecycleSubscription (upval), a1 (val), u17 (ref), getLocalUserId (upval)
                    -- upvalues: a2 (val), a3 (val), a4 (val), a5 (val), makeUploadedMomentItem (upval)
                    -- upvalues: HttpService (upval), MomentStatus (upval), u18 (ref)
                    -- upvalues: FFlagMomentsPostFeedbackIxpEnabled (upval), a8 (val), logMomentsLayerExposure (upval)
                    -- upvalues: FStringMomentsPostFeedbackIxpLayer (upval), FFlagMomentsPostFeedback (upval)
                    -- upvalues: MomentsGetMomentsUserStore (upval), u153 (upval), u19 (ref), u20 (ref)
                    -- upvalues: FFlagMomentsHidePostStatusToast (upval), FFlagMomentsPostFeedbackListener (upval)
                    -- upvalues: a7 (val), GetPostStatusCardStore (upval)
                    if FFlagMomentsRefreshProfileOnPostStatus
                        or FFlagMomentsOptimisticProfilePending and u16 ~= nil then
                        postLifecycleSubscription.subscribe()
                    end

                    if u16 ~= nil then
                        u16.captureSnapshot()
                    end

                    a1.setUploading()

                    if FFlagMomentsOptimisticProfilePending and u16 ~= nil and u17 == nil then
                        local v1 = getLocalUserId()

                        if v1 ~= nil then
                            local v2 = makeUploadedMomentItem(0, a2, a3, a4, a5)
                            v2.momentId = HttpService:GenerateGUID(false)
                            v2.status = MomentStatus.Pending
                            local success, err = pcall(Content.fromObject, a2)

                            if success then
                                v2.localContent = err
                            end

                            u17 = v2.momentId
                            u18 = v1

                            if FFlagMomentsPostFeedbackIxpEnabled and a8 then
                                logMomentsLayerExposure(FStringMomentsPostFeedbackIxpLayer)
                            end

                            local v3 = if not FFlagMomentsPostFeedback then nil else os.clock()
                            MomentsGetMomentsUserStore(false).prependPendingUserMoment(v1, v2, v3)

                            if FFlagMomentsPostFeedback then
                                u153:debug("event=pending_moment_added momentId={}", v2.momentId)

                                u19 = v2.localContent
                                u20 = v3 or os.clock()
                            end

                            if FFlagMomentsHidePostStatusToast then
                                if a7 then
                                    GetPostStatusCardStore(false).markUploading(v2.momentId)
                                end
                            elseif FFlagMomentsPostFeedbackListener and a7 then
                                GetPostStatusCardStore(false).markUploading(v2.momentId)
                            end
                        end
                    end
                end,
    }
    v1.setFailed = if not FFlagMomentsOptimisticProfilePending then
        a1.setFailed
    else
        if u16 == nil then
            a1.setFailed
        else
            function(a1_2)
                -- Line: 358
                -- upvalues: u18 (ref), u17 (ref), MomentsGetMomentsUserStore (upval)
                -- upvalues: FFlagMomentsPostFeedbackResultCards (upval), a7 (val), GetPostStatusCardStore (upval)
                -- upvalues: u19 (ref), a2 (val), a6 (val), u20 (ref), u21 (ref), GetToastStore (upval)
                -- upvalues: FFlagMomentsHidePostStatusToast (upval), FFlagMomentsPostFeedbackListener (upval)
                -- upvalues: u16 (val), a1 (val)
                if u18 ~= nil and u17 ~= nil then
                    MomentsGetMomentsUserStore(false).removePendingUserMoment(u18, u17)
                end

                if FFlagMomentsPostFeedbackResultCards and a7 then
                    local v1 = true

                    if a1_2 ~= "Moderated" then
                        v1 = a1_2 == tostring(Enum.UploadCaptureResult.CaptureModerated)
                    end

                    if not v1 and u17 ~= nil then
                        GetPostStatusCardStore(false).add({
                            cardType = "UploadFailed",
                            id = u17,
                            localContent = u19,
                            captureType = a2.CaptureType,
                            creationSessionId = a6,
                            localId = if a2.LocalId == nil then nil else tostring(a2.LocalId),
                            startedAtClock = u20,
                        })

                        if u21 ~= nil then
                            GetToastStore(false).dismissToast(u21)

                            u21 = nil
                        end
                    end
                end

                if FFlagMomentsHidePostStatusToast then
                    if a7 and u17 ~= nil then
                        GetPostStatusCardStore(false).stopAwaitingLiveCard(u17, nil)
                    end
                elseif FFlagMomentsPostFeedbackListener and a7 and u17 ~= nil then
                    GetPostStatusCardStore(false).stopAwaitingLiveCard(u17, nil)
                end

                if u16.isCurrent() then
                    a1.setFailed(a1_2)
                end
            end

    function v1.setSuccess(a1_2)
        -- Line: 382
        -- upvalues: FFlagMomentsHidePostStatusToast (upval), FFlagMomentsPostFeedbackListener (upval), a7 (val)
        -- upvalues: u17 (ref), GetPostStatusCardStore (upval), a1 (val), FFlagMomentsOptimisticProfilePending (upval)
        -- upvalues: u18 (ref), u19 (ref), a2 (val), a6 (val), u20 (ref), u22 (ref), FFlagMomentsPostFeedback (upval)
        -- upvalues: isPendingMomentModerated (upval), u153 (upval), stopAwaitingLiveCard (val)
        -- upvalues: MomentsGetMomentsUserStore (upval), u16 (val), setPublishedPostOnUploadStore (upval)
        -- upvalues: FFlagMomentsPostFeedbackResultCards (upval), u21 (ref), GetToastStore (upval)
        -- upvalues: FFlagMomentsHydratePublishedFeedItem (upval), setPublishedMomentOnUploadStore (upval)
        -- upvalues: makeUploadedMomentItem (upval), a3 (val), a4 (val), a5 (val)
        -- upvalues: FFlagMomentsRefreshOwnMomentsAfterPublish (upval), refreshOwnMomentsAfterPublish (upval)
        if type(a1_2) ~= "number" then
            if FFlagMomentsHidePostStatusToast then
                if a7 and u17 ~= nil then
                    GetPostStatusCardStore(false).stopAwaitingLiveCard(u17, nil)
                end
            elseif FFlagMomentsPostFeedbackListener and a7 and u17 ~= nil then
                GetPostStatusCardStore(false).stopAwaitingLiveCard(u17, nil)
            end

            a1.setSuccess(a1_2)

            return
        end

        if FFlagMomentsOptimisticProfilePending and u18 ~= nil and u17 ~= nil then
            local u24 = u18
            local u25 = u17

            if FFlagMomentsHidePostStatusToast then
                if a7 then
                    GetPostStatusCardStore(false).awaitLiveCard(u25)

                    if FFlagMomentsPostFeedbackListener then
                        GetPostStatusCardStore(false).setCardFields({
                            cardType = "Live",
                            id = u25,
                            localContent = u19,
                            captureType = a2.CaptureType,
                            creationSessionId = a6,
                            localId = if a2.LocalId == nil then nil else tostring(a2.LocalId),
                            startedAtClock = u20,
                        })
                    end
                end
            elseif FFlagMomentsPostFeedbackListener and a7 then
                GetPostStatusCardStore(false).awaitLiveCard(u25)

                if FFlagMomentsPostFeedbackListener then
                    GetPostStatusCardStore(false).setCardFields({
                        cardType = "Live",
                        id = u25,
                        localContent = u19,
                        captureType = a2.CaptureType,
                        creationSessionId = a6,
                        localId = if a2.LocalId == nil then nil else tostring(a2.LocalId),
                        startedAtClock = u20,
                    })
                end
            end

            task.delay(
                if not FFlagMomentsPostFeedbackListener then game:GetFastInt("MomentsPendingMomentTtlSeconds") else if not u22 then game:GetFastInt("MomentsPendingMomentTtlSeconds") else game:GetFastInt("MomentsPendingCorrelatedMomentTtlSeconds"),
                function()
                    -- Line: 412
                    -- upvalues: FFlagMomentsPostFeedback (upval), isPendingMomentModerated (upval), u24 (val)
                    -- upvalues: u25 (val), u153 (upval), FFlagMomentsHidePostStatusToast (upval)
                    -- upvalues: FFlagMomentsPostFeedbackListener (upval), a7 (upval), stopAwaitingLiveCard (upval)
                    -- upvalues: MomentsGetMomentsUserStore (upval)
                    if FFlagMomentsPostFeedback and isPendingMomentModerated(u24, u25) then
                        u153:debug("event=pending_moment_ttl_skipped momentId={} reason=moderated", u25)
                        return
                    end

                    if FFlagMomentsPostFeedback then
                        u153:debug("event=pending_moment_ttl_expired momentId={}", u25)
                    end

                    if FFlagMomentsHidePostStatusToast then
                        if a7 then
                            stopAwaitingLiveCard()
                        end
                    elseif FFlagMomentsPostFeedbackListener and a7 then
                        stopAwaitingLiveCard()
                    end

                    local v1 = MomentsGetMomentsUserStore(false)
                    v1.removePendingUserMoment(u24, u25)
                    v1.invalidateUser(u24)
                end
            )
        end

        if u16 ~= nil then
            local spawn = task.spawn
            local v1 = if not FFlagMomentsPostFeedbackResultCards then
                nil
            else
                if not a7 then
                    nil
                else
                    function(a1)
                        -- Line: 440
                        -- upvalues: u17 (upval), GetPostStatusCardStore (upval), u19 (upval), a2 (upval), a6 (upval)
                        -- upvalues: u20 (upval), u21 (upval), GetToastStore (upval)
                        if u17 == nil then
                            return
                        end

                        GetPostStatusCardStore(false).add({
                            cardType = "Live",
                            id = u17,
                            localContent = u19,
                            publishedMoment = a1,
                            captureType = a2.CaptureType,
                            creationSessionId = a6,
                            localId = if a2.LocalId == nil then nil else tostring(a2.LocalId),
                            startedAtClock = u20,
                        })

                        if u21 ~= nil then
                            GetToastStore(false).dismissToast(u21)

                            u21 = nil
                        end
                    end

            spawn(setPublishedPostOnUploadStore, u16, a1, u17, v1, if FFlagMomentsHidePostStatusToast then if not a7 then nil else stopAwaitingLiveCard else if not FFlagMomentsPostFeedbackListener then nil else if not a7 then nil else stopAwaitingLiveCard)

            return
        end

        if FFlagMomentsHydratePublishedFeedItem then
            task.spawn(setPublishedMomentOnUploadStore, a1_2, a1)
            return
        end

        a1.setSuccess((makeUploadedMomentItem(a1_2, a2, a3, a4, a5)))

        if FFlagMomentsRefreshOwnMomentsAfterPublish then
            task.spawn(refreshOwnMomentsAfterPublish, a1_2)
        end
    end

    v1.setCorrelationId = if not FFlagMomentsPostFeedbackListener then
        nil
    else
        function(a1)
            -- Line: 468
            -- upvalues: u18 (ref), u17 (ref), u22 (ref), MomentsGetMomentsUserStore (upval), u153 (upval)
            -- types: a1: string
            if u18 ~= nil and u17 ~= nil then
                u22 = MomentsGetMomentsUserStore(false).setPendingUserMomentCorrelationId(u18, u17, a1)
                u153:debug("event=pending_moment_correlated momentId={} correlationId={}", u17, a1)
            end
        end

    function v1.hasPendingRecord() -- Line: 485; upvalues: u17 (ref)
        return u17 ~= nil
    end

    function v1.setPostingSnackbarId(a1) -- Line: 488; upvalues: u21 (ref); types: a1: number
        u21 = a1
    end

    return v1
end

local function makePostFeedbackToastStore(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 499
    -- upvalues: fireAnalyticsEvent (val), EventNames (val), FFlagMomentsPostFeedbackResultCards (val)
    -- types: a2: function, a3: function, a4: string, a5: string, a6: string, a7: string?
    local v1 = table.clone(a1)

    function v1.triggerToast(a1_2)
        -- Line: 510
        -- upvalues: a7 (val), a4 (val), a2 (val), a1 (val), a3 (val), fireAnalyticsEvent (upval), EventNames (upval)
        -- upvalues: a8 (val), FFlagMomentsPostFeedbackResultCards (upval), a5 (val), a6 (val)
        if a7 ~= nil and a1_2.title == a4 and a2() then
            local v1 = a1.triggerToast({text = "", variant = "snackbar", placement = "bottom", title = a7})
            a3(v1)
            fireAnalyticsEvent(EventNames.MomentPostSnackbarShown, a8)

            return v1
        end

        if FFlagMomentsPostFeedbackResultCards
            and a1_2.title == a5
            and a1_2.text == a6
            and a2() then
            return 0
        end

        return a1.triggerToast(a1_2)
    end

    return v1
end

return function(a1)
    -- Line: 536
    -- upvalues: FFlagMomentsPostFeedback (val), FFlagMomentsPostFeedbackIxpEnabled (val), useLocalization (val)
    -- upvalues: u154 (val), FFlagMomentsPostFeedbackPostingSnackbar (val), usePostFeedbackStrings (val)
    -- upvalues: GetFFlagEnableMomentTextGeneration (val), React (val), GetUploadStore (val), GetToastStore (val)
    -- upvalues: generateMomentText (val), momentGeneratedTextFeedback (val), MomentsCreation (val), u156 (val)
    -- upvalues: makeUploadStore (val), FFlagMomentsPostFeedbackResultCards (val), publishMomentWithUpload (val)
    -- upvalues: makePostFeedbackEventFields (val), fireAnalyticsEvent (val), EventNames (val)
    -- types: a1: table
    local onExit = a1.onExit
    local captureSource = a1.captureSource
    local u6 = if not FFlagMomentsPostFeedback then nil else a1.postFeedback == true
    local u13 = if not FFlagMomentsPostFeedbackIxpEnabled then
        nil
    else
        a1.logsPostFeedbackExposure == true
    local u17 = useLocalization(u154)
    local postingSnackbar = if not FFlagMomentsPostFeedbackPostingSnackbar then
        nil
    else
        usePostFeedbackStrings().postingSnackbar
    local u30 = nil

    if GetFFlagEnableMomentTextGeneration() then
        u30 = React.useRef({})
    end

    return (React.useMemo(
        function()
            -- Line: 560
            -- upvalues: GetUploadStore (upval), GetToastStore (upval), GetFFlagEnableMomentTextGeneration (upval)
            -- upvalues: u30 (ref), onExit (val), captureSource (val), generateMomentText (upval)
            -- upvalues: momentGeneratedTextFeedback (upval), u17 (val), MomentsCreation (upval), u156 (upval)
            -- upvalues: makeUploadStore (upval), FFlagMomentsPostFeedbackResultCards (upval), u6 (val)
            -- upvalues: FFlagMomentsPostFeedbackIxpEnabled (upval), u13 (val), publishMomentWithUpload (upval)
            -- upvalues: postingSnackbar (val), makePostFeedbackEventFields (upval), fireAnalyticsEvent (upval)
            -- upvalues: EventNames (upval)
            local u2 = GetUploadStore(false)
            local u5 = GetToastStore(false)
            local v1 = GetFFlagEnableMomentTextGeneration()

            local function triggerGenerationToast(a1) -- Line: 570; upvalues: u5 (val), u30 (upval)
                local v1 = u5.triggerToast(a1)

                if u30 ~= nil then
                    table.insert(u30.current, v1)
                end
            end

            return {
                exitCreationFlow = onExit,
                captureSource = captureSource,
                generateMomentText = if not v1 then nil else generateMomentText,
                momentGeneratedTextFeedback = if not v1 then nil else momentGeneratedTextFeedback,
                onGenerateTextManualEditBlocked = if not v1 then
                    nil
                else
                    function() -- Line: 583; upvalues: u17 (upval), u5 (val), u30 (upval)
                        local v1 = u5.triggerToast({
                            title = u17.generateInProgressTitle,
                            text = u17.generateInProgressBody,
                        })

                        if u30 ~= nil then
                            table.insert(u30.current, v1)
                        end
                    end,
                onGenerateTextSuccess = if not v1 then
                    nil
                else
                    function() -- Line: 591; upvalues: u17 (upval), u5 (val), u30 (upval)
                        local v1 = u5.triggerToast({title = u17.generatedTitle, text = u17.generatedBody})

                        if u30 ~= nil then
                            table.insert(u30.current, v1)
                        end
                    end,
                onGenerateTextFailure = if not v1 then
                    nil
                else
                    function() -- Line: 596; upvalues: u17 (upval), u5 (val), u30 (upval)
                        local v1 = u5.triggerToast({title = u17.generateFailedTitle, text = u17.generateFailedBody})

                        if u30 ~= nil then
                            table.insert(u30.current, v1)
                        end
                    end,
                onGenerateTextFiltered = if not v1 then
                    nil
                else
                    function() -- Line: 606; upvalues: u17 (upval), u5 (val), u30 (upval)
                        local v1 = u5.triggerToast({
                            title = u17.generateFilteredTitle,
                            text = u17.generateFilteredBody,
                        })

                        if u30 ~= nil then
                            table.insert(u30.current, v1)
                        end
                    end,
                onGenerateTextWillReplaceInput = if not v1 then
                    nil
                else
                    function() -- Line: 614; upvalues: u17 (upval), u5 (val), u30 (upval)
                        local v1 = u5.triggerToast({
                            title = u17.generateOverrideTitle,
                            text = u17.generateOverrideBody,
                        })

                        if u30 ~= nil then
                            table.insert(u30.current, v1)
                        end
                    end,
                dismissGenerationToasts = if not v1 then
                    nil
                else
                    function() -- Line: 622; upvalues: u30 (upval), u5 (val)
                        if u30 ~= nil then
                            for i, j in u30.current do
                                u5.dismissToast(j)
                            end

                            u30.current = {}
                        end
                    end,
                isTextFiltered = MomentsCreation.isTextFiltered,
                createMoment = if not u156 then
                    function(a1, a2, a3, a4, a5, a6)
                        -- Line: 642
                        -- upvalues: makeUploadStore (upval), u2 (val), FFlagMomentsPostFeedbackResultCards (upval)
                        -- upvalues: u6 (upval), FFlagMomentsPostFeedbackIxpEnabled (upval), u13 (upval)
                        -- upvalues: publishMomentWithUpload (upval), u17 (upval), postingSnackbar (upval), u5 (val)
                        -- upvalues: makePostFeedbackEventFields (upval), fireAnalyticsEvent (upval), EventNames (upval)
                        -- types: a3: string, a4: string?, a5: number?, a6: boolean?
                        local v1
                        local v2 = makeUploadStore(u2, a1, a2, a3, a5, a4, if not FFlagMomentsPostFeedbackResultCards then nil else u6, if not FFlagMomentsPostFeedbackIxpEnabled then nil else u13)
                        local v3 = publishMomentWithUpload
                        local v4 = {localizations = u17, uploadStore = v2}

                        if not u6 then
                            v1 = u5
                        else
                            local failedBody, failedTitle, hasPendingRecord, publishingTitle, setPostingSnackbarId,
                                u52, u62, u79

                            if postingSnackbar ~= nil then
                                u52 = u5
                                hasPendingRecord = v2.hasPendingRecord
                                setPostingSnackbarId = v2.setPostingSnackbarId
                                publishingTitle = u17.publishingTitle
                                failedTitle = u17.failedTitle
                                failedBody = u17.failedBody
                                u62 = postingSnackbar
                                u79 = makePostFeedbackEventFields({
                                    creationSessionId = a4,
                                    localId = if a1.LocalId == nil then nil else tostring(a1.LocalId),
                                    captureType = a1.CaptureType,
                                })
                                v1 = table.clone(u52)

                                function v1.triggerToast(a1)
                                    -- Line: 510
                                    -- upvalues: u62 (val), publishingTitle (val), hasPendingRecord (val), u52 (val)
                                    -- upvalues: setPostingSnackbarId (val), fireAnalyticsEvent (upval)
                                    -- upvalues: EventNames (upval), u79 (val)
                                    -- upvalues: FFlagMomentsPostFeedbackResultCards (upval), failedTitle (val)
                                    -- upvalues: failedBody (val)
                                    if u62 ~= nil
                                        and a1.title == publishingTitle
                                        and hasPendingRecord() then
                                        local v1 = u52.triggerToast({
                                            text = "",
                                            variant = "snackbar",
                                            placement = "bottom",
                                            title = u62,
                                        })
                                        setPostingSnackbarId(v1)
                                        fireAnalyticsEvent(EventNames.MomentPostSnackbarShown, u79)

                                        return v1
                                    end

                                    if FFlagMomentsPostFeedbackResultCards
                                        and a1.title == failedTitle
                                        and a1.text == failedBody
                                        and hasPendingRecord() then
                                        return 0
                                    end

                                    return u52.triggerToast(a1)
                                end
                            elseif not FFlagMomentsPostFeedbackResultCards then
                                v1 = u5
                            else
                                u52 = u5
                                hasPendingRecord = v2.hasPendingRecord
                                setPostingSnackbarId = v2.setPostingSnackbarId
                                publishingTitle = u17.publishingTitle
                                failedTitle = u17.failedTitle
                                failedBody = u17.failedBody
                                u62 = postingSnackbar
                                u79 = makePostFeedbackEventFields({
                                    creationSessionId = a4,
                                    localId = if a1.LocalId == nil then nil else tostring(a1.LocalId),
                                    captureType = a1.CaptureType,
                                })
                                v1 = table.clone(u52)

                                function v1.triggerToast(a1)
                                    -- Line: 510
                                    -- upvalues: u62 (val), publishingTitle (val), hasPendingRecord (val), u52 (val)
                                    -- upvalues: setPostingSnackbarId (val), fireAnalyticsEvent (upval)
                                    -- upvalues: EventNames (upval), u79 (val)
                                    -- upvalues: FFlagMomentsPostFeedbackResultCards (upval), failedTitle (val)
                                    -- upvalues: failedBody (val)
                                    if u62 ~= nil
                                        and a1.title == publishingTitle
                                        and hasPendingRecord() then
                                        local v1 = u52.triggerToast({
                                            text = "",
                                            variant = "snackbar",
                                            placement = "bottom",
                                            title = u62,
                                        })
                                        setPostingSnackbarId(v1)
                                        fireAnalyticsEvent(EventNames.MomentPostSnackbarShown, u79)

                                        return v1
                                    end

                                    if FFlagMomentsPostFeedbackResultCards
                                        and a1.title == failedTitle
                                        and a1.text == failedBody
                                        and hasPendingRecord() then
                                        return 0
                                    end

                                    return u52.triggerToast(a1)
                                end
                            end
                        end

                        v4.toastStore = v1
                        v4.creationSessionId = a4
                        v4.resolvedTimeLength = a5
                        v4.commentsEnabled = a6

                        v3(a1, a2, a3, v4)
                    end
                else
                    function(a1, a2, a3, a4, a5) -- Line: 633; types: a3: string, a4: string?, a5: number?
                        print((("[moments-creation] dev publish (not uploaded): \"%*\""):format(a3)))
                    end,
            }
        end,
        {onExit, captureSource, u17, postingSnackbar, u6, u13}
    ))
end