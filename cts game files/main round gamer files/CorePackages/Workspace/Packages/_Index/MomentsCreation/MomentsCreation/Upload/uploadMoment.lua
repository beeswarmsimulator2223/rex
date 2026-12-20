-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Upload.uploadMoment
-- Decompile time: 26.37 ms

local CaptureService = game:GetService("CaptureService")
local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local EventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local normalizeMomentMetadata = require(MomentsCreation.Utils.normalizeMomentMetadata)
local completeMomentUpload = require(MomentsCreation.Upload.completeMomentUpload)
local Logger = require(MomentsCreation.Logger)
local FFlagMomentsTextOverlayV2Redesign = require(Parent.MomentsCommon).Flags.FFlagMomentsTextOverlayV2Redesign
local GetFFlagMomentsUseUploadPostAsync = MomentsCommon.Flags.GetFFlagMomentsUseUploadPostAsync
local u50 = game:DefineFastFlag("MomentsPostUploadFailureReasons", false)
local makePostMetadata = require(MomentsCreation.Utils.makePostMetadata)
local FFlagMomentsCreationSessionId = require(MomentsCreation.Flags.FFlagMomentsCreationSessionId)
local FFlagMomentsPostFeedbackListener = require(Parent.SharedFlags).FFlagMomentsPostFeedbackListener
local enumName = makeCreationEventFields.enumName
local EngineFeature = game:GetEngineFeature("CaptureServiceUploadUniverseIdOverride")
local EngineFeature_2 = game:GetEngineFeature("CaptureServiceStartUploadCoreScriptBypass")

game:DefineFastString("MomentsUploadUniverseId", "8357232245")
game:DefineFastInt("MomentsUploadPollIntervalSeconds", 5)
game:DefineFastInt("MomentsUploadMaxPollAttempts", 120)

local function logValue(a1) -- Line: 77; upvalues: enumName (val)
    return (string.gsub(string.gsub(enumName(a1) or "nil", "\r", "\\r"), "\n", "\\n"))
end

local function injectUniverseIdOverride(a1) -- Line: 84
    local GameId = game.GameId

    if GameId ~= nil and GameId > 0 then
        return a1
    end

    local v1 = table.clone(a1)
    v1.universeIdOverride = tonumber((game:GetFastString("MomentsUploadUniverseId")))

    return v1
end

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 94
    -- upvalues: CaptureService (val), EngineFeature (val), normalizeMomentMetadata (val), Logger (val)
    -- upvalues: EngineFeature_2 (val), enumName (val), MomentsCommon (val), fireAnalyticsEvent (val), EventNames (val)
    -- upvalues: GetFFlagMomentsUseUploadPostAsync (val), makePostMetadata (val)
    -- upvalues: FFlagMomentsTextOverlayV2Redesign (val), makeCreationEventFields (val)
    -- upvalues: FFlagMomentsPostFeedbackListener (val), completeMomentUpload (val), FFlagMomentsCreationSessionId (val)
    -- upvalues: u50 (val), MomentsCreation (val)
    -- types: a4: table, a5: table, a6: table, a7: table?, a8: table?, a9: string?
    local v1, v2
    local u12 = a10

    if not u12 then
        u12 = CaptureService
    end

    if not EngineFeature then
        v1 = a2
    else
        local GameId = game.GameId

        if GameId == nil or not (GameId > 0) then
            v2 = table.clone(a2)
            v2.universeIdOverride = tonumber((game:GetFastString("MomentsUploadUniverseId")))
            v1 = v2
        else
            v1 = a2
        end
    end

    local u33 = v1
    local u37 = normalizeMomentMetadata(v1)
    v2 = Logger
    local v3 = string.gsub(string.gsub(enumName(EngineFeature_2) or "nil", "\r", "\\r"), "\n", "\\n")
    local v4 = string.gsub(string.gsub(enumName(true) or "nil", "\r", "\\r"), "\n", "\\n")
    local LocalId = a1.LocalId
    local v5 = string.gsub(string.gsub(enumName(LocalId) or "nil", "\r", "\\r"), "\n", "\\n")
    local CaptureType = a1.CaptureType
    local v6 = string.gsub(string.gsub(enumName(CaptureType) or "nil", "\r", "\\r"), "\n", "\\n")
    local SourcePlaceId = a1.SourcePlaceId
    local v7 = string.gsub(string.gsub(enumName(SourcePlaceId) or "nil", "\r", "\\r"), "\n", "\\n")
    local SourceUniverseId = a1.SourceUniverseId

    v2:debug("event=upload_start CaptureServiceStartUploadCoreScriptBypass={} MomentsUseBackendPostStatusNotification={} localId={} captureType={} sourcePlaceId={} sourceUniverseId={}", v3, v4, v5, v6, v7, (string.gsub(string.gsub(enumName(SourceUniverseId) or "nil", "\r", "\\r"), "\n", "\\n")))
    a5.setUploading()
    a6.triggerToast({title = a4.publishingTitle, text = a4.publishingBody})

    local function publishFields(a1) -- Line: 140; upvalues: a9 (val); types: a1: table
        a1.creationSessionId = a9
        return a1
    end

    local function fireUploadFailed(a1_2, a2)
        -- Line: 145
        -- upvalues: MomentsCommon (upval), a1 (val), a9 (val), fireAnalyticsEvent (upval), EventNames (upval)
        -- types: a1_2: table, a2: string?
        MomentsCommon.Analytics.reportMomentsCreationStep("upload", "failed", a2)

        a1_2.localId = tostring(a1.LocalId)
        a1_2.creationSessionId = a9

        fireAnalyticsEvent(EventNames.UploadCaptureFailed, a1_2)
    end

    task.spawn(function()
        -- Line: 152
        -- upvalues: GetFFlagMomentsUseUploadPostAsync (upval), Logger (upval), a1 (val), enumName (upval)
        -- upvalues: makePostMetadata (upval), FFlagMomentsTextOverlayV2Redesign (upval), u33 (val), u37 (ref), a9 (val)
        -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), makeCreationEventFields (upval), a11 (val)
        -- upvalues: FFlagMomentsPostFeedbackListener (upval), a5 (val), completeMomentUpload (upval), a6 (val)
        -- upvalues: a7 (val), a8 (val), a4 (val), FFlagMomentsCreationSessionId (upval), u50 (upval)
        -- upvalues: MomentsCreation (upval), MomentsCommon (upval), EngineFeature_2 (upval), u12 (val), a3 (val)
        local LocalId_14, LocalId_15, err_5, success_5, v1, v2, v3, v4, v5, v6, v7, v8, v9

        if GetFFlagMomentsUseUploadPostAsync() then
            v1 = Logger
            local LocalId = a1.LocalId

            v1:debug("event=path_selected path=post_upload localId={}", (string.gsub(string.gsub(enumName(LocalId) or "nil", "\r", "\\r"), "\n", "\\n")))

            local u33_2 = makePostMetadata(if not FFlagMomentsTextOverlayV2Redesign then u37 else u33, a1, a9)
            local v10 = fireAnalyticsEvent
            local EditingFlowMomentPublished = EventNames.EditingFlowMomentPublished
            v7 = makeCreationEventFields.makeCaptureDescriptorFields(a1)
            v7.creationSessionId = a9

            v10(EditingFlowMomentPublished, v7)

            local success, err = pcall(function() -- Line: 167; upvalues: a11 (upval), u33_2 (val)
                return (a11 or game:GetService("MomentsService")):CreatePostAsync(u33_2)
            end)

            if success then
                v7 = Logger
                local LocalId_2 = a1.LocalId
                v9 = string.gsub(string.gsub(enumName(LocalId_2) or "nil", "\r", "\\r"), "\n", "\\n")
                local assetId = err.assetId

                v7:debug("event=post_upload_success localId={} assetId={}", v9, (string.gsub(string.gsub(enumName(assetId) or "nil", "\r", "\\r"), "\n", "\\n")))

                if FFlagMomentsPostFeedbackListener
                    and type(err.operationId) == "string"
                    and err.operationId ~= "" then
                    local setCorrelationId = a5.setCorrelationId

                    if setCorrelationId ~= nil then
                        setCorrelationId(err.operationId)
                    end
                end

                completeMomentUpload(
                    err.assetId,
                    {
                        uploadStore = a5,
                        toastStore = a6,
                        feedStore = a7,
                        myCreationsStore = a8,
                        localizations = a4,
                        onPostedToFeed = function()
                            -- Line: 195
                            -- upvalues: err (val), a1 (upval), enumName (upval), FFlagMomentsCreationSessionId (upval)
                            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), a9 (upval)
                            local v1 = {
                                assetId = tostring(err.assetId),
                                localId = tostring(a1.LocalId),
                                captureType = enumName(a1.CaptureType),
                            }

                            if FFlagMomentsCreationSessionId
                                and err.operationId ~= nil
                                and err.operationId ~= "" then
                                v1.correlationId = err.operationId
                            end

                            local v2 = fireAnalyticsEvent
                            local EditingFlowMomentPostedToFeed = EventNames.EditingFlowMomentPostedToFeed
                            v1.creationSessionId = a9

                            v2(EditingFlowMomentPostedToFeed, v1)
                        end,
                    }
                )

                return
            end

            v7 = Logger
            local LocalId_3 = a1.LocalId

            v7:debug("event=post_upload_failed localId={} error={}", string.gsub(string.gsub(enumName(LocalId_3) or "nil", "\r", "\\r"), "\n", "\\n"), (string.gsub(string.gsub(enumName(err) or "nil", "\r", "\\r"), "\n", "\\n")))
            a5.setFailed("GenericFailure")
            a6.triggerToast({title = a4.failedTitle, text = a4.failedBody})

            v7 = {
                status = "GenericFailure",
                error = tostring(err),
                captureType = enumName(a1.CaptureType),
            }
            v8 = if not u50 then
                "GenericFailure"
            else
                require(MomentsCreation.Upload.classifyPostUploadError)(err)

            MomentsCommon.Analytics.reportMomentsCreationStep("upload", "failed", v8)

            v7.localId = tostring(a1.LocalId)
            v7.creationSessionId = a9

            fireAnalyticsEvent(EventNames.UploadCaptureFailed, v7)

            return
        end

        if not EngineFeature_2 then
            local v11
            v1 = Logger
            local LocalId_5 = a1.LocalId

            v1:debug("event=path_selected path=fallback localId={}", (string.gsub(string.gsub(enumName(LocalId_5) or "nil", "\r", "\\r"), "\n", "\\n")))

            local success_2, err_2 = pcall(function()
                -- Line: 234
                -- upvalues: u12 (upval), a1 (upval), u37 (upval), a3 (upval)
                u12:UploadCaptureAndPostMoment(a1, u37, a3)
            end)

            if success_2 then
                v11 = fireAnalyticsEvent
                local EditingFlowMomentPublished_2 = EventNames.EditingFlowMomentPublished
                v8 = makeCreationEventFields.makeCaptureDescriptorFields(a1)
                v8.creationSessionId = a9

                v11(EditingFlowMomentPublished_2, v8)
            end

            if success_2 then
                MomentsCommon.Analytics.reportMomentsCreationStep("upload", "success")
                return
            end

            a5.setFailed("GenericFailure")
            a6.triggerToast({title = a4.failedTitle, text = a4.failedBody})

            v11 = {
                error = tostring(err_2),
                captureType = enumName(a1.CaptureType),
                status = "GenericFailure",
            }
            MomentsCommon.Analytics.reportMomentsCreationStep("upload", "failed", "GenericFailure")

            v11.localId = tostring(a1.LocalId)
            v11.creationSessionId = a9

            fireAnalyticsEvent(EventNames.UploadCaptureFailed, v11)

            return
        end

        v1 = Logger
        local LocalId_7 = a1.LocalId

        v1:debug("event=path_selected path=two_phase localId={}", (string.gsub(string.gsub(enumName(LocalId_7) or "nil", "\r", "\\r"), "\n", "\\n")))

        local success_3, err_3, u816 = pcall(function() -- Line: 266; upvalues: u12 (upval), a1 (upval)
            return u12:StartUploadCaptureAsync(a1)
        end)

        if not success_3 then
            v7 = Logger
            local LocalId_9 = a1.LocalId

            v7:debug("event=start_upload localId={} pcallSuccess=false status=pcall_error errorClass={}", string.gsub(string.gsub(enumName(LocalId_9) or "nil", "\r", "\\r"), "\n", "\\n"), (typeof(err_3)))
        else
            v7 = Logger
            local LocalId_8 = a1.LocalId

            v7:debug("event=start_upload localId={} pcallSuccess=true status={}", string.gsub(string.gsub(enumName(LocalId_8) or "nil", "\r", "\\r"), "\n", "\\n"), (string.gsub(string.gsub(enumName(err_3) or "nil", "\r", "\\r"), "\n", "\\n")))
        end

        if not success_3 then
            a5.setFailed("StartUploadFailed")
            a6.triggerToast({title = a4.failedTitle, text = a4.failedBody})

            v7 = {status = enumName(err_3), captureType = enumName(a1.CaptureType)}
            v7.status = "StartUploadFailed"
            v7.error = tostring(err_3)

            MomentsCommon.Analytics.reportMomentsCreationStep("upload", "failed", "StartUploadFailed")

            v7.localId = tostring(a1.LocalId)
            v7.creationSessionId = a9

            fireAnalyticsEvent(EventNames.UploadCaptureFailed, v7)

            return
        end

        if err_3 ~= Enum.UploadCaptureResult.Success then
            if err_3 == Enum.UploadCaptureResult.CaptureModerated then
                a6.triggerToast({title = a4.removedTitle, text = a4.removedBody})
            elseif err_3 ~= Enum.UploadCaptureResult.UploadQuotaReached then
                a6.triggerToast({title = a4.failedTitle, text = a4.failedBody})
            else
                a6.triggerToast({title = a4.failedTitle, text = a4.uploadQuotaReachedBody})
            end

            a5.setFailed((tostring(err_3)))

            v7 = {status = enumName(err_3), captureType = enumName(a1.CaptureType)}
            v8 = enumName(err_3)

            MomentsCommon.Analytics.reportMomentsCreationStep("upload", "failed", v8)

            v7.localId = tostring(a1.LocalId)
            v7.creationSessionId = a9

            fireAnalyticsEvent(EventNames.UploadCaptureFailed, v7)

            return
        end

        local success_4, err_4 = pcall(function()
            -- Line: 322
            -- upvalues: u12 (upval), a1 (upval), u37 (upval), a3 (upval)
            u12:UploadCaptureAndPostMoment(a1, u37, a3)
        end)
        local v12 = Logger
        local LocalId_12 = a1.LocalId

        v12:debug("event=registration localId={} pcallSuccess={} errorClass={}", string.gsub(string.gsub(enumName(LocalId_12) or "nil", "\r", "\\r"), "\n", "\\n"), tostring(success_4), if not success_4 then typeof(err_4) else "none")

        if not success_4 then
            a5.setFailed("RegistrationFailed")
            a6.triggerToast({title = a4.failedTitle, text = a4.failedBody})

            v12 = {
                status = "RegistrationFailed",
                error = tostring(err_4),
                captureType = enumName(a1.CaptureType),
            }
            MomentsCommon.Analytics.reportMomentsCreationStep("upload", "failed", "RegistrationFailed")

            v12.localId = tostring(a1.LocalId)
            v12.creationSessionId = a9

            fireAnalyticsEvent(EventNames.UploadCaptureFailed, v12)

            return
        end

        v12 = fireAnalyticsEvent
        local EditingFlowMomentPublished_3 = EventNames.EditingFlowMomentPublished
        local v13 = makeCreationEventFields.makeCaptureDescriptorFields(a1)
        v13.creationSessionId = a9

        v12(EditingFlowMomentPublished_3, v13)

        v12 = false
        v9 = nil
        local FastInt = game:GetFastInt("MomentsUploadPollIntervalSeconds")
        local FastInt_2 = game:GetFastInt("MomentsUploadMaxPollAttempts")

        for i = 1, FastInt_2 do
            task.wait(FastInt)

            success_5, err_5, u589 = pcall(function() -- Line: 363; upvalues: u12 (upval), u816 (val)
                return u12:CheckUploadCaptureStatusAsync(u816)
            end)
            v2 = not v12 or success_5 and err_5 ~= v9
            v3 = not success_5 or err_5 ~= Enum.UploadCaptureResult.UploadPending
            v4 = i % 6 == 0

            if success_5 then
                v12 = true
                v9 = err_5
            end

            if i == 1 or v2 or v3 or v4 then
                if not success_5 then
                    v5 = Logger
                    LocalId_15 = a1.LocalId

                    v5:debug("event=poll localId={} attempt={} pcallSuccess=false status=pcall_error errorClass={}", string.gsub(string.gsub(enumName(LocalId_15) or "nil", "\r", "\\r"), "\n", "\\n"), tostring(i), (typeof(err_5)))
                else
                    v5 = Logger
                    LocalId_14 = a1.LocalId

                    v5:debug("event=poll localId={} attempt={} pcallSuccess=true status={} assetId={} heartbeat={}", string.gsub(string.gsub(enumName(LocalId_14) or "nil", "\r", "\\r"), "\n", "\\n"), tostring(i), string.gsub(string.gsub(enumName(err_5) or "nil", "\r", "\\r"), "\n", "\\n"), string.gsub(string.gsub(enumName(u589) or "nil", "\r", "\\r"), "\n", "\\n"), (tostring(v4 and not v2)))
                end
            end

            if not success_5 then
                a5.setFailed("PollError")
                a6.triggerToast({title = a4.failedTitle, text = a4.failedBody})

                v5 = {
                    status = "PollError",
                    error = tostring(err_5),
                    captureType = enumName(a1.CaptureType),
                }
                MomentsCommon.Analytics.reportMomentsCreationStep("upload", "failed", "PollError")

                v5.localId = tostring(a1.LocalId)
                v5.creationSessionId = a9

                fireAnalyticsEvent(EventNames.UploadCaptureFailed, v5)

                return
            end

            if err_5 == Enum.UploadCaptureResult.Success then
                completeMomentUpload(
                    u589,
                    {
                        uploadStore = a5,
                        toastStore = a6,
                        feedStore = a7,
                        myCreationsStore = a8,
                        localizations = a4,
                        onPostedToFeed = function()
                            -- Line: 416
                            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), u589 (val), a1 (upval)
                            -- upvalues: enumName (upval), a9 (upval)
                            fireAnalyticsEvent(
                                EventNames.EditingFlowMomentPostedToFeed,
                                {
                                    assetId = tostring(u589),
                                    localId = tostring(a1.LocalId),
                                    captureType = enumName(a1.CaptureType),
                                    creationSessionId = a9,
                                }
                            )
                        end,
                    }
                )
                return
            end

            if err_5 ~= Enum.UploadCaptureResult.UploadPending then
                if err_5 == Enum.UploadCaptureResult.CaptureModerated then
                    a5.setFailed("Moderated")
                    a6.triggerToast({title = a4.removedTitle, text = a4.removedBody})

                    v5 = {status = enumName(err_5), captureType = enumName(a1.CaptureType)}
                    v6 = enumName(err_5)

                    MomentsCommon.Analytics.reportMomentsCreationStep("upload", "failed", v6)

                    v5.localId = tostring(a1.LocalId)
                    v5.creationSessionId = a9

                    fireAnalyticsEvent(EventNames.UploadCaptureFailed, v5)

                    return
                end

                a5.setFailed((tostring(err_5)))
                a6.triggerToast({title = a4.failedTitle, text = a4.failedBody})

                v5 = {status = enumName(err_5), captureType = enumName(a1.CaptureType)}
                v6 = enumName(err_5)

                MomentsCommon.Analytics.reportMomentsCreationStep("upload", "failed", v6)

                v5.localId = tostring(a1.LocalId)
                v5.creationSessionId = a9

                fireAnalyticsEvent(EventNames.UploadCaptureFailed, v5)

                return
            end
        end

        local v14 = Logger
        local LocalId_19 = a1.LocalId

        v14:debug("event=poll_timeout localId={} attempts={}", string.gsub(string.gsub(enumName(LocalId_19) or "nil", "\r", "\\r"), "\n", "\\n"), (tostring(FastInt_2)))
        a5.setFailed("Timeout")
        a6.triggerToast({title = a4.failedTitle, text = a4.failedBody})

        v14 = {status = "Timeout", captureType = enumName(a1.CaptureType)}
        MomentsCommon.Analytics.reportMomentsCreationStep("upload", "failed", "Timeout")

        v14.localId = tostring(a1.LocalId)
        v14.creationSessionId = a9

        fireAnalyticsEvent(EventNames.UploadCaptureFailed, v14)
    end)
end