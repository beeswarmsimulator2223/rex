-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Upload.createMoment
-- Decompile time: 7.66 ms

local CaptureService = game:GetService("CaptureService")
local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local EventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local normalizeMomentMetadata = require(MomentsCreation.Utils.normalizeMomentMetadata)
local GetFFlagMomentsUseUploadPostAsync = MomentsCommon.Flags.GetFFlagMomentsUseUploadPostAsync
local makePostMetadata = require(MomentsCreation.Utils.makePostMetadata)
local FFlagMomentsCreationSessionId = require(MomentsCreation.Flags.FFlagMomentsCreationSessionId)
local FFlagMomentsCreateMomentOutcomeEvents = require(MomentsCreation.Flags.FFlagMomentsCreateMomentOutcomeEvents)
local EngineFeature = game:GetEngineFeature("CaptureServiceUploadUniverseIdOverride")

game:DefineFastString("MomentsUploadUniverseId", "8357232245")

local function injectUniverseIdOverride(a1) -- Line: 72
    local GameId = game.GameId

    if GameId ~= nil and GameId > 0 then
        return a1
    end

    local v1 = table.clone(a1)
    v1.universeIdOverride = tonumber((game:GetFastString("MomentsUploadUniverseId")))

    return v1
end

local function makePublishedFields(a1, a2) -- Line: 85; upvalues: makeCreationEventFields (val); types: a2: string?
    local v1 = makeCreationEventFields.makeCaptureDescriptorFields(a1)

    for i, j in makeCreationEventFields.makeCreationBaseFields(a2) do
        v1[i] = j
    end

    return v1
end

return function(a1, a2, a3, a4, a5)
    -- Line: 93
    -- upvalues: EngineFeature (val), normalizeMomentMetadata (val), GetFFlagMomentsUseUploadPostAsync (val)
    -- upvalues: makePostMetadata (val), FFlagMomentsCreationSessionId (val)
    -- upvalues: FFlagMomentsCreateMomentOutcomeEvents (val), fireAnalyticsEvent (val), EventNames (val)
    -- upvalues: makeCreationEventFields (val), CaptureService (val)
    -- types: a4: string?
    local v1, v2, v3, v4, v5

    if not EngineFeature then
        v2 = a2
    else
        local GameId = game.GameId

        if GameId == nil or not (GameId > 0) then
            v4 = table.clone(a2)
            v4.universeIdOverride = tonumber((game:GetFastString("MomentsUploadUniverseId")))
            v2 = v4
        else
            v2 = a2
        end
    end

    local u27 = normalizeMomentMetadata(v2)
    local v6 = GetFFlagMomentsUseUploadPostAsync()

    if not v6 then
        local success_3, err_3 = pcall(function()
            -- Line: 128
            -- upvalues: CaptureService (upval), a1 (val), u27 (ref), a3 (val)
            CaptureService:UploadCaptureAndPostMoment(a1, u27, a3)
        end)
        v3 = success_3
        v4 = err_3
    else
        local u47 = makePostMetadata(a2, a1, if not FFlagMomentsCreationSessionId then nil else a4)

        if not FFlagMomentsCreateMomentOutcomeEvents then
            local success_2, err_2 = pcall(function() -- Line: 122; upvalues: a5 (val), u47 (val)
                (a5 or game:GetService("MomentsService")):CreatePostAsync(u47)
            end)
            v3 = success_2
            v4 = err_2
        else
            local EditingFlowMomentPublished = EventNames.EditingFlowMomentPublished
            v1 = makeCreationEventFields.makeCaptureDescriptorFields(a1)

            for i, j in makeCreationEventFields.makeCreationBaseFields(a4) do
                v1[i] = j
            end

            fireAnalyticsEvent(EditingFlowMomentPublished, v1)

            local success, err = pcall(function() -- Line: 116; upvalues: a5 (val), u47 (val)
                return (a5 or game:GetService("MomentsService")):CreatePostAsync(u47)
            end)
            v3 = success
            v4 = err
        end
    end

    if not v3 then
        v5 = {
            status = "GenericFailure",
            captureType = makeCreationEventFields.enumName(a1.CaptureType),
            localId = tostring(a1.LocalId),
            error = tostring(v4),
        }

        for i6, i7 in makeCreationEventFields.makeCreationBaseFields(a4) do
            v5[i6] = i7
        end

        fireAnalyticsEvent(EventNames.UploadCaptureFailed, v5)

        return false
    end

    if FFlagMomentsCreateMomentOutcomeEvents and v6 then
        v5 = v4
        local assetId = if v5 == nil then nil else v5.assetId
        local operationId = if v5 == nil then nil else v5.operationId
        v1 = {
            assetId = if assetId == nil then nil else if assetId == 0 then nil else tostring(assetId),
        }
        v1.localId = tostring(a1.LocalId)
        v1.captureType = makeCreationEventFields.enumName(a1.CaptureType)

        if FFlagMomentsCreationSessionId and operationId ~= nil and operationId ~= "" then
            v1.correlationId = operationId
        end

        for k, n in makeCreationEventFields.makeCreationBaseFields(a4) do
            v1[k] = n
        end

        fireAnalyticsEvent(EventNames.EditingFlowMomentPostedToFeed, v1)

        return true
    end

    v5 = makeCreationEventFields.makeCaptureDescriptorFields(a1)

    for m, i5 in makeCreationEventFields.makeCreationBaseFields(a4) do
        v5[m] = i5
    end

    fireAnalyticsEvent(EventNames.EditingFlowMomentPublished, v5)

    return true
end