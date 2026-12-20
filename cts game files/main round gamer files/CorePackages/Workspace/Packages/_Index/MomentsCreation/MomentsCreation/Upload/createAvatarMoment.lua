-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Upload.createAvatarMoment
-- Decompile time: 6.33 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local Promise = require(Parent.Promise)
local EventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local createAvatarMomentLook = require(MomentsCreation.Requests.createAvatarMomentLook)
local makePostMetadata = require(MomentsCreation.Utils.makePostMetadata)

require(MomentsCreation.Types.CreationFlowTypes)

local FFlagMomentsAvatarPostEmoteName = require(MomentsCreation.Flags.FFlagMomentsAvatarPostEmoteName)
local FFlagMomentsAvatarLookPublishErrors = require(Parent.SharedFlags).FFlagMomentsAvatarLookPublishErrors
local getAvatarLookPublishErrorMessageKey = require(MomentsCreation.Upload.getAvatarLookPublishErrorMessageKey)

local function fireAvatarMomentFailure(a1, a2, a3)
    -- Line: 32
    -- upvalues: makeCreationEventFields (val), fireAnalyticsEvent (val), EventNames (val)
    -- types: a1: string, a2: string, a3: string?
    local v1 = {status = "GenericFailure", error = ("%*: %*"):format(a1, a2)}

    for i, j in makeCreationEventFields.makeCreationBaseFields(a3) do
        v1[i] = j
    end

    fireAnalyticsEvent(EventNames.UploadCaptureFailed, v1)
end

local function postAvatarMoment(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 43
    -- upvalues: makePostMetadata (val), FFlagMomentsAvatarPostEmoteName (val), fireAvatarMomentFailure (val)
    -- upvalues: makeCreationEventFields (val), fireAnalyticsEvent (val), EventNames (val)
    -- types: a2: number, a4: string, a5: string?, a6: boolean?
    local u11 = makePostMetadata(
        {description = a4, edits = a3, commentsEnabled = a6},
        nil,
        a5
    )
    u11.media = {
        {
            avatar = {
                outfitId = a2,
                cameraData = a1.AvatarPost.cameraData,
                emoteName = if not FFlagMomentsAvatarPostEmoteName then nil else a1.SceneSpec.args.emote,
            },
        },
    }
    local success, err = pcall(function() -- Line: 71; upvalues: a7 (val), u11 (val)
        (a7 or game:GetService("MomentsService")):CreatePostAsync(u11)
    end)

    if not success then
        warn((("[MomentsCreation] Avatar Moment post failed: %*"):format((tostring(err)))))
        fireAvatarMomentFailure("AvatarPostFailed", tostring(err), a5)

        return false
    end

    local v1 = makeCreationEventFields.makeCreationBaseFields(a5)
    v1.captureType = "avatar"

    fireAnalyticsEvent(EventNames.EditingFlowMomentPublished, v1)

    return true
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 87
    -- upvalues: makeCreationEventFields (val), fireAnalyticsEvent (val), EventNames (val), Promise (val)
    -- upvalues: createAvatarMomentLook (val), fireAvatarMomentFailure (val), FFlagMomentsAvatarLookPublishErrors (val)
    -- upvalues: getAvatarLookPublishErrorMessageKey (val), postAvatarMoment (val)
    -- types: a3: string, a4: string?, a5: boolean?
    local success, err = pcall(a1.AvatarPost.getLookRequest)

    if success then
        return ((createAvatarMomentLook(err)):andThen(function(a1_2)
            -- Line: 103
            -- upvalues: fireAvatarMomentFailure (upval), a4 (val), FFlagMomentsAvatarLookPublishErrors (upval)
            -- upvalues: getAvatarLookPublishErrorMessageKey (upval), makeCreationEventFields (upval)
            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), postAvatarMoment (upval), a1 (val), a2 (val)
            -- upvalues: a3 (val), a5 (val), a6 (val)
            if not (a1_2.statusCode < 200) and not (300 <= a1_2.statusCode) then
                if a1_2.outfitId ~= nil and not (a1_2.outfitId <= 0) then
                    return (postAvatarMoment(a1, a1_2.outfitId, a2, a3, a4, a5, a6))
                end

                warn("[MomentsCreation] Avatar Look response is missing a positive outfitId")

                local v1 = {
                    status = "GenericFailure",
                    error = "AvatarPostLookCreationFailed: MissingPositiveOutfitId",
                }

                for i, j in makeCreationEventFields.makeCreationBaseFields(a4) do
                    v1[i] = j
                end

                fireAnalyticsEvent(EventNames.UploadCaptureFailed, v1)

                return false
            end

            warn((("[MomentsCreation] Avatar Look creation failed with HTTP %*"):format(a1_2.statusCode)))
            fireAvatarMomentFailure("AvatarPostLookCreationFailed", ("HTTP %*"):format(a1_2.statusCode), a4)

            if FFlagMomentsAvatarLookPublishErrors then
                local v2 = getAvatarLookPublishErrorMessageKey(a1_2.errorCode)

                if v2 ~= nil then
                    return {didPublish = false, errorMessageKey = v2}
                end
            end

            return false
        end)):catch(function(a1)
            -- Line: 133
            -- upvalues: a4 (val), makeCreationEventFields (upval), fireAnalyticsEvent (upval), EventNames (upval)
            warn((("[MomentsCreation] Avatar Look request failed: %*"):format((tostring(a1)))))

            local v1 = {
                status = "GenericFailure",
                error = ("AvatarPostLookCreationFailed: %*"):format((tostring(a1))),
            }

            for i, j in makeCreationEventFields.makeCreationBaseFields(a4) do
                v1[i] = j
            end

            fireAnalyticsEvent(EventNames.UploadCaptureFailed, v1)

            return false
        end)
    end

    warn((("[MomentsCreation] Failed to build Avatar Look request: %*"):format((tostring(err)))))

    local v1 = {
        status = "GenericFailure",
        error = ("AvatarPostLookCreationFailed: %*"):format((tostring(err))),
    }

    for i, j in makeCreationEventFields.makeCreationBaseFields(a4) do
        v1[i] = j
    end

    fireAnalyticsEvent(EventNames.UploadCaptureFailed, v1)

    return Promise.resolve(false)
end