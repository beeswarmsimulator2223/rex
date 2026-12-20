-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.CreationController.createCreationController
-- Decompile time: 46.49 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Cryo = require(Parent.Cryo)
local Signals = require(Parent.Signals)
local Constants = require(MomentsCreation.Constants)
local CreationFlowState = require(MomentsCreation.Enums.CreationFlowState)
local DialogType = require(MomentsCreation.Enums.DialogType)
local MomentType = require(MomentsCreation.Enums.MomentType)

require(MomentsCreation.Types.CreationFlowTypes)
require(Parent.MomentsTypes)

local creationToolRegistry = require(MomentsCreation.Tools.creationToolRegistry)
local defaultCreationTools = require(MomentsCreation.Tools.defaultCreationTools)
local createCapturePreviewController = require(MomentsCreation.Preview.createCapturePreviewController)
local createTTSAudioManager = require(MomentsCreation.Audio.createTTSAudioManager)
local createEditSession = require(MomentsCreation.Stores.createEditSession)
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeDefaultTextOverlayEdit = require(MomentsCreation.Utils.makeDefaultTextOverlayEdit)
local clampTtsStartTime = require(MomentsCreation.Utils.clampTtsStartTime)
local isAvatarMoment = require(MomentsCreation.Utils.isAvatarMoment)
local FFlagMomentsCommentsCreatorControl = require(MomentsCreation.Flags.FFlagMomentsCommentsCreatorControl)
local GetFFlagMomentsTTSAudioOverlay = require(MomentsCreation.Flags.GetFFlagMomentsTTSAudioOverlay)
local GetFFlagMomentsTTSStartTimePositioning = require(MomentsCreation.Flags.GetFFlagMomentsTTSStartTimePositioning)
local FFlagMomentsTTSVoiceSelector = require(MomentsCreation.Flags.FFlagMomentsTTSVoiceSelector)
local FFlagMomentsTTSPublishMetadataEdits = require(MomentsCreation.Flags.FFlagMomentsTTSPublishMetadataEdits)
local FFlagMomentsTTSDraftRestore = require(MomentsCreation.Flags.FFlagMomentsTTSDraftRestore)
local FFlagMomentsCreationSkipPublishWithoutCapture = require(MomentsCreation.Flags.FFlagMomentsCreationSkipPublishWithoutCapture)
local GetFFlagMomentsGenerateTextInTextOverlay = require(MomentsCreation.Flags.GetFFlagMomentsGenerateTextInTextOverlay)
local FFlagMomentsTextOverlayOnPhotos = require(MomentsCreation.Flags.FFlagMomentsTextOverlayOnPhotos)
local FFlagMomentsAvatarMomentAutoAddMusic = require(MomentsCreation.Flags.FFlagMomentsAvatarMomentAutoAddMusic)
local FIntMomentsAvatarMomentAutoAddMusicTopN = require(MomentsCreation.Flags.FIntMomentsAvatarMomentAutoAddMusicTopN)
local FFlagMomentsReframeTool = require(MomentsCreation.Flags.FFlagMomentsReframeTool)
local FFlagMomentsCreateAvatarPosts = require(Parent.SharedFlags).FFlagMomentsCreateAvatarPosts
local FFlagMomentsRenderCreatePostStatus = require(Parent.SharedFlags).FFlagMomentsRenderCreatePostStatus
local FFlagMomentsAvatarLookPublishErrors = require(Parent.SharedFlags).FFlagMomentsAvatarLookPublishErrors
local MomentsDraftStorage = require(MomentsCreation.Storage.MomentsDraftStorage)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local MomentsCommon = require(Parent.MomentsCommon)
local EventNames = MomentsCommon.Analytics.EventNames
local SessionManager = MomentsCommon.Analytics.SessionManager
local FunnelEventNames = MomentsCommon.Analytics.FunnelEventNames
local GetFFlagEnableMomentTextGeneration = MomentsCommon.Flags.GetFFlagEnableMomentTextGeneration
local GetFFlagMomentsCreationSaveDraft = MomentsCommon.Flags.GetFFlagMomentsCreationSaveDraft
local FFlagMomentTextGenerationFilteredSignal = MomentsCommon.Flags.FFlagMomentTextGenerationFilteredSignal
local FFlagMomentsTextOverlayV2Redesign = MomentsCommon.Flags.FFlagMomentsTextOverlayV2Redesign
local FFlagMomentsCreationGalleryExitAnalytics = MomentsCommon.Flags.FFlagMomentsCreationGalleryExitAnalytics
local createComputed = Signals.createComputed
local createSignal = Signals.createSignal

return function(a1)
    -- Line: 94
    -- upvalues: defaultCreationTools (val), FFlagMomentsReframeTool (val), creationToolRegistry (val)
    -- upvalues: SessionManager (val), FunnelEventNames (val), MomentsCreation (val), Constants (val)
    -- upvalues: FIntMomentsAvatarMomentAutoAddMusicTopN (val), FFlagMomentsCreateAvatarPosts (val)
    -- upvalues: CreationFlowState (val), FFlagMomentsAvatarMomentAutoAddMusic (val), createSignal (val)
    -- upvalues: FFlagMomentsRenderCreatePostStatus (val), createComputed (val)
    -- upvalues: GetFFlagEnableMomentTextGeneration (val), isAvatarMoment (val), MomentType (val)
    -- upvalues: GetFFlagMomentsTTSAudioOverlay (val), createCapturePreviewController (val), createTTSAudioManager (val)
    -- upvalues: Cryo (val), makeCreationEventFields (val), GetFFlagMomentsCreationSaveDraft (val)
    -- upvalues: MomentsDraftStorage (val), fireAnalyticsEvent (val), EventNames (val)
    -- upvalues: FFlagMomentsCreationGalleryExitAnalytics (val), MomentsCommon (val), createEditSession (val)
    -- upvalues: GetFFlagMomentsTTSStartTimePositioning (val), clampTtsStartTime (val)
    -- upvalues: FFlagMomentTextGenerationFilteredSignal (val), Parent (val), FFlagMomentsAvatarLookPublishErrors (val)
    -- upvalues: DialogType (val), FFlagMomentsCreationSkipPublishWithoutCapture (val)
    -- upvalues: FFlagMomentsTTSDraftRestore (val), FFlagMomentsCommentsCreatorControl (val)
    -- upvalues: FFlagMomentsTTSPublishMetadataEdits (val), FFlagMomentsTTSVoiceSelector (val)
    -- upvalues: FFlagMomentsTextOverlayV2Redesign (val), FFlagMomentsTextOverlayOnPhotos (val)
    -- upvalues: makeDefaultTextOverlayEdit (val), GetFFlagMomentsGenerateTextInTextOverlay (val)
    -- types: a1: table
    local getActiveGeneration, getIsGenerating, setActiveGeneration, setIsGenerating, u188, v1
    local store = a1.store
    local host = a1.host

    if not host then
        host = {}
    end

    if host.toolKinds ~= nil then
        local v2 = {}

        for i, j in host.toolKinds do
            v2[j] = true
        end

        for k, n in defaultCreationTools do
            if v2[n.kind] then
                table.insert(
                    {},
                    n
                )
            end
        end
    end

    if FFlagMomentsReframeTool and host.excludeToolKinds ~= nil then
        for m, i5 in defaultCreationTools do
            if table.find(host.excludeToolKinds, i5.kind) == nil then
                table.insert(
                    {},
                    i5
                )
            end
        end
    end

    local registry = a1.registry

    if not registry then
        local v3
        registry = creationToolRegistry(v3)
    end

    if SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow) == nil then
        SessionManager.startSession(FunnelEventNames.FunnelTypes.CreationFlow)
    end

    local random = a1.random

    if not random then
        function random(a1) -- Line: 124; types: a1: number
            return Random.new():NextInteger(1, a1)
        end
    end

    local function autoAddTrendingMusic(a1)
        -- Line: 130
        -- upvalues: store (val), MomentsCreation (upval), Constants (upval)
        -- upvalues: FIntMomentsAvatarMomentAutoAddMusicTopN (upval), random (val)
        store.setMusicAutoAdd({status = "pending"})

        local GetMusicStore = require(MomentsCreation.Stores.GetMusicStore)
        task.spawn(function()
            -- Line: 133
            -- upvalues: GetMusicStore (val), Constants (upval), store (upval), a1 (val)
            -- upvalues: FIntMomentsAvatarMomentAutoAddMusicTopN (upval), random (upval)
            local v1 = GetMusicStore(false).fetchLandingMusic(Constants.ScreenshotMusicDuration)
            local v2 = store.getMusicAutoAdd(false)

            if v2 ~= nil and v2.status == "pending" then
                local v3 = store.getSelectedCapture(false)

                if v3 == a1 and store.getEditsMap(false).music == nil then
                    v3 = math.min(FIntMomentsAvatarMomentAutoAddMusicTopN, #v1)

                    if v3 < 1 then
                        store.setMusicAutoAdd(nil)
                        return
                    end

                    local v4 = random(v3)
                    local AssetId = v1[v4].AssetId

                    store.setCommittedEdit(
                        "music",
                        {startTime = 0, assetId = AssetId}
                    )

                    store.setMusicAutoAdd({status = "added", assetId = AssetId, rank = v4})
                end
            end
        end)
    end

    if FFlagMomentsCreateAvatarPosts
        and a1.initialAvatarMoment ~= nil
        and (store.getSelectedCapture(false)) ~= a1.initialAvatarMoment then
        store.clearEdits(CreationFlowState.Preview)
        store.onSelectedCaptureUpdated(a1.initialAvatarMoment)

        if FFlagMomentsAvatarMomentAutoAddMusic and FIntMomentsAvatarMomentAutoAddMusicTopN > 0 then
            autoAddTrendingMusic(a1.initialAvatarMoment)
        end
    end

    local u125 = nil
    local getActiveSession = store.getActiveSession
    local setActiveSession = store.setActiveSession
    local v4, u134 = createSignal(nil)
    local u142 = nil
    local u143 = nil

    if FFlagMomentsRenderCreatePostStatus then
        local v5, v6 = createSignal(false)
        u142 = v5
        u143 = v6
    end

    local u152 = createComputed(function(a1) -- Line: 189; upvalues: store (val), registry (val)
        local v1
        local v2 = {}
        local v3 = (store.getEditsMap(a1))
        local v4 = nil
        local v5 = nil

        for i, j in v3, v4, v5 do
            if j ~= nil then
                v1 = registry.get(i)

                if v1 == nil or v1.toEdits == nil then
                    v2[i] = j
                else
                    for k, n in v1.toEdits(j) do
                        v2[k] = n
                    end
                end
            end
        end

        return v2
    end)

    local function dropPendingMusicAutoAdd() -- Line: 208; upvalues: store (val)
        local v1 = store.getMusicAutoAdd(false)

        if v1 ~= nil and v1.status == "pending" then
            store.setMusicAutoAdd(nil)
        end
    end

    local function makeMusicAutoAddPublishFields() -- Line: 215; upvalues: store (val), u152 (val)
        local v1 = store.getMusicAutoAdd(false)

        if v1 ~= nil and v1.status == "added" then
            local music = u152(false).music
            return {
                musicAutoAddOutcome = if music ~= nil then
                    if music.assetId ~= v1.assetId then "replaced" else "kept"
                else
                    "removed",
                musicAutoAddRank = tostring(v1.rank),
            }
        end

        return {}
    end

    if not GetFFlagEnableMomentTextGeneration() then
        local v7, v8 = createSignal(false)
        getIsGenerating = v7
        setIsGenerating = v8
    else
        getIsGenerating = store.getIsGenerating
        setIsGenerating = store.setIsGenerating
    end

    if not GetFFlagEnableMomentTextGeneration() then
        local v9
        v9, v1 = createSignal(nil)
        getActiveGeneration = v9
        setActiveGeneration = v1
    else
        getActiveGeneration = store.getActiveGeneration
        setActiveGeneration = store.setActiveGeneration
    end

    local function cancelActiveGeneration()
        -- Line: 259
        -- upvalues: getActiveGeneration (ref), setActiveGeneration (ref), setIsGenerating (ref)
        local v1 = getActiveGeneration(false)

        if v1 == nil then
            return
        end

        v1.promise:cancel()
        setActiveGeneration(nil)
        setIsGenerating(false)
    end

    v1, u188 = createSignal(false)
    local v10, v11 = createSignal(nil)
    local v12 = createComputed(function(a1)
        -- Line: 279
        -- upvalues: store (val), FFlagMomentsCreateAvatarPosts (upval), isAvatarMoment (upval), MomentType (upval)
        -- upvalues: host (val), FFlagMomentsReframeTool (upval), u152 (val), registry (val)
        local v1, v2
        local v3 = store.getSelectedCapture(a1)
        local CaptureType = if v3 == nil then nil else v3.CaptureType
        local Avatar = if not FFlagMomentsCreateAvatarPosts then
            nil
        else
            if not isAvatarMoment(v3) then nil else MomentType.Avatar
        local v4 = {canGenerateText = host.generateMomentText ~= nil, captureType = CaptureType}
        v4.capture = if not FFlagMomentsReframeTool then nil else v3
        v4.momentType = Avatar
        v4.getComposedEdits = u152
        local v5 = {}

        for i, j in registry.getAll() do
            v1 = true

            if j.supportedCaptureTypes ~= nil then
                v1 = false

                if CaptureType ~= nil then
                    v1 = table.find(j.supportedCaptureTypes, CaptureType) ~= nil
                end
            end

            if FFlagMomentsCreateAvatarPosts and Avatar ~= nil then
                v2 = false

                if j.supportedMomentTypes ~= nil then
                    v2 = table.find(j.supportedMomentTypes, Avatar) ~= nil
                end

                v1 = v2
            end

            if v1 then
                if j.isAvailable == nil or j.isAvailable(v4) then
                    table.insert(v5, j)
                end
            end
        end

        return v5
    end)
    local u211 = createComputed(function(a1) -- Line: 311; upvalues: store (val), registry (val)
        local v1 = store.getStep(a1)

        for i, j in registry.getAll() do
            if j.step == v1 then
                return j
            end
        end

        return nil
    end)
    local v13 = createComputed(function(a1) -- Line: 325; upvalues: u211 (val), getActiveSession (ref), u152 (val)
        local v1 = u211(a1)

        if v1 ~= nil and v1.kind == "trim" then
            local v2 = getActiveSession(a1)
            local v3 = if v2 == nil then nil else v2.getDraft(a1)

            if v3 ~= nil and v3.startTime ~= nil and v3.endTime ~= nil then
                return {startTime = v3.startTime, endTime = v3.endTime}
            end
        end

        local trim = u152(a1).trim

        if trim ~= nil and trim.startTime ~= nil and trim.endTime ~= nil then
            return {startTime = trim.startTime, endTime = trim.endTime}
        end

        return nil
    end)
    local v14 = createComputed(function(a1) -- Line: 344; upvalues: u211 (val), getActiveSession (ref), u152 (val)
        local v1 = u211(a1)

        if v1 ~= nil and v1.kind == "music" then
            local v2 = getActiveSession(a1)
            local v3 = if v2 == nil then nil else v2.getDraft(a1)

            if v3 ~= nil and v3.assetId ~= nil then
                return v3
            end
        end

        return u152(a1).music
    end)
    local v15 = createComputed(function(a1)
        -- Line: 356
        -- upvalues: GetFFlagMomentsTTSAudioOverlay (upval), u211 (val), getActiveSession (ref), u152 (val)
        if not GetFFlagMomentsTTSAudioOverlay then
            return nil
        end

        local v1 = u211(a1)

        if v1 ~= nil and v1.kind == "voice" then
            local v2 = getActiveSession(a1)
            local v3 = if v2 == nil then nil else v2.getDraft(a1)

            if v3 ~= nil and v3.text ~= nil and v3.text ~= "" then
                return v3
            end
        end

        return u152(a1).tts
    end)
    local preview = a1.preview

    if not preview then
        preview = createCapturePreviewController(store, v13, v14)
    end

    local v16 = true

    if host.toolKinds ~= nil then
        v16 = table.find(host.toolKinds, "voice") ~= nil
    end

    local ttsAudio = nil

    if a1.ttsAudio ~= nil then
        ttsAudio = a1.ttsAudio
    elseif GetFFlagMomentsTTSAudioOverlay and v16 then
        ttsAudio = store.getTTSAudio(false)

        if ttsAudio == nil then
            ttsAudio = createTTSAudioManager(nil, host.ttsAudioParent)
            store.setTTSAudio(ttsAudio)
        end
    end

    local function dismissModal() -- Line: 390; upvalues: u134 (val)
        u134(nil)
    end

    local function withCreationSession(a1)
        -- Line: 401
        -- upvalues: SessionManager (upval), FunnelEventNames (upval), Cryo (upval), makeCreationEventFields (upval)
        -- types: a1: table
        return Cryo.Dictionary.join(a1, makeCreationEventFields.makeCreationBaseFields((SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow))))
    end

    local function dismiss()
        -- Line: 626
        -- upvalues: FFlagMomentsRenderCreatePostStatus (upval), host (val), FFlagMomentsCreateAvatarPosts (upval)
        -- upvalues: store (val), isAvatarMoment (upval), GetFFlagEnableMomentTextGeneration (upval)
        -- upvalues: getActiveGeneration (ref), setActiveGeneration (ref), setIsGenerating (ref), u134 (val), a1 (val)
        -- upvalues: CreationFlowState (upval), ttsAudio (ref), GetFFlagMomentsCreationSaveDraft (upval)
        -- upvalues: MomentsDraftStorage (upval)
        if FFlagMomentsRenderCreatePostStatus
            and host.canDismissCreationFlow ~= nil
            and not host.canDismissCreationFlow() then
            return
        end

        local v1 = if not FFlagMomentsCreateAvatarPosts then nil else store.getSelectedCapture(false)
        local v2 = FFlagMomentsCreateAvatarPosts and isAvatarMoment(v1)

        if GetFFlagEnableMomentTextGeneration() then
            local v3 = getActiveGeneration(false)

            if v3 ~= nil then
                v3.promise:cancel()
                setActiveGeneration(nil)
                setIsGenerating(false)
            end

            if host.dismissGenerationToasts ~= nil then
                host.dismissGenerationToasts()
            end
        end

        u134(nil)
        store.clearEdits(if not a1.excludeGallery then CreationFlowState.Gallery else CreationFlowState.Preview)

        if ttsAudio ~= nil then
            ttsAudio.destroy()
            store.setTTSAudio(nil)
        end

        if GetFFlagMomentsCreationSaveDraft() and not host.disableDrafts and not v2 then
            MomentsDraftStorage.clear()
        end

        if host.exitCreationFlow ~= nil then
            host.exitCreationFlow()
        end
    end

    local function emitGeneratedTextFeedback(a1)
        -- Line: 669
        -- upvalues: FFlagMomentTextGenerationFilteredSignal (upval), host (val), store (val)
        -- types: a1: string
        if FFlagMomentTextGenerationFilteredSignal and host.momentGeneratedTextFeedback ~= nil then
            local v1 = store.getGenerationToken(false)

            if v1 ~= nil and v1 ~= "" then
                (host.momentGeneratedTextFeedback(v1, a1)):catch(function() -- Line: 677
                end)
            end
        end
    end

    local u328 = 0

    local function acceptPublishTap() -- Line: 699; upvalues: host (val), a1 (val), u328 (ref)
        if host.publishDebounceSeconds == nil then
            return true
        end

        local v1 = if a1.clock == nil then os.clock() else a1.clock()

        if v1 - u328 < host.publishDebounceSeconds then
            return false
        end

        u328 = v1

        return true
    end

    local function settlePublishResult(a1)
        -- Line: 713
        -- upvalues: Parent (upval), FFlagMomentsRenderCreatePostStatus (upval), u143 (ref), host (val)
        -- upvalues: FFlagMomentsAvatarLookPublishErrors (upval), dismiss (val)
        local Promise = require(Parent.Promise)

        if FFlagMomentsRenderCreatePostStatus and Promise.is(a1) then
            u143(true)

            local function finishPublish(a1, a2)
                -- Line: 717
                -- upvalues: u143 (upval), host (upval), FFlagMomentsAvatarLookPublishErrors (upval), dismiss (upval)
                -- types: a1: boolean, a2: string?
                u143(false)

                if host.onPublishFinished ~= nil then
                    if not FFlagMomentsAvatarLookPublishErrors or a2 == nil then
                        host.onPublishFinished(a1)
                    else
                        host.onPublishFinished(a1, a2)
                    end
                end

                if a1 then
                    dismiss()
                end
            end

            a1:andThen(
                function(a1)
                    -- Line: 730
                    -- upvalues: FFlagMomentsAvatarLookPublishErrors (upval), u143 (upval), host (upval)
                    -- upvalues: dismiss (upval)
                    local v1

                    if FFlagMomentsAvatarLookPublishErrors and type(a1) == "table" then
                        v1 = a1.didPublish == true
                        local errorMessageKey = a1.errorMessageKey

                        u143(false)

                        if host.onPublishFinished ~= nil then
                            if not FFlagMomentsAvatarLookPublishErrors or errorMessageKey == nil then
                                host.onPublishFinished(v1)
                            else
                                host.onPublishFinished(v1, errorMessageKey)
                            end
                        end

                        if not v1 then
                            return
                        end

                        dismiss()

                        return
                    end

                    v1 = false

                    if type(a1) == "boolean" then
                        v1 = a1
                    end

                    u143(false)

                    if host.onPublishFinished ~= nil then
                        host.onPublishFinished(v1)
                    end

                    if v1 then
                        dismiss()
                    end
                end,
                function() -- Line: 736; upvalues: u143 (upval), host (upval)
                    u143(false)

                    if host.onPublishFinished ~= nil then
                        host.onPublishFinished(false)
                    end
                end
            )

            return
        end

        dismiss()
    end

    u125 = {
        getStep = store.getStep,
        navigate = function(a1) -- Line: 406; upvalues: store (val)
            store.navigate(a1)
        end,
        returnToGallery = function()
            -- Line: 411
            -- upvalues: GetFFlagEnableMomentTextGeneration (upval), getActiveGeneration (ref)
            -- upvalues: setActiveGeneration (ref), setIsGenerating (ref), store (val), CreationFlowState (upval)
            -- upvalues: setActiveSession (ref), ttsAudio (ref), GetFFlagMomentsCreationSaveDraft (upval), host (val)
            -- upvalues: MomentsDraftStorage (upval), fireAnalyticsEvent (upval), EventNames (upval)
            -- upvalues: withCreationSession (val)
            if GetFFlagEnableMomentTextGeneration() then
                local v1 = getActiveGeneration(false)

                if v1 ~= nil then
                    v1.promise:cancel()
                    setActiveGeneration(nil)
                    setIsGenerating(false)
                end
            end

            store.clearEdits(CreationFlowState.Gallery)
            setActiveSession(nil)

            if ttsAudio ~= nil then
                ttsAudio.reset()
            end

            if GetFFlagMomentsCreationSaveDraft() then
                if not host.disableDrafts then
                    MomentsDraftStorage.clear()
                end

                fireAnalyticsEvent(
                    EventNames.MomentsReturnToGallery,
                    withCreationSession({})
                )
            end
        end,
        getSelectedCapture = store.getSelectedCapture,
        selectCapture = function(a1)
            -- Line: 435
            -- upvalues: getActiveGeneration (ref), GetFFlagEnableMomentTextGeneration (upval)
            -- upvalues: setActiveGeneration (ref), setIsGenerating (ref), store (val)
            -- upvalues: FFlagMomentsCreationGalleryExitAnalytics (upval), fireAnalyticsEvent (upval)
            -- upvalues: EventNames (upval), withCreationSession (val), makeCreationEventFields (upval)
            -- upvalues: MomentsCommon (upval)
            local v1 = getActiveGeneration(false)

            if GetFFlagEnableMomentTextGeneration() and v1 ~= nil and a1 ~= v1.capture then
                local v2 = getActiveGeneration(false)

                if v2 ~= nil then
                    v2.promise:cancel()
                    setActiveGeneration(nil)
                    setIsGenerating(false)
                end
            end

            store.onSelectedCaptureUpdated(a1)

            if FFlagMomentsCreationGalleryExitAnalytics then
                local setGalleryPickedCapture = store.setGalleryPickedCapture

                if setGalleryPickedCapture ~= nil then
                    setGalleryPickedCapture(a1)
                end
            end

            if a1 ~= nil then
                fireAnalyticsEvent(EventNames.EditingFlowGalleryItemSelected, withCreationSession(makeCreationEventFields.makeToolFieldFromKind("gallery")))
                MomentsCommon.Analytics.reportMomentsCreationStep("gallery_selected")
            end
        end,
        getDescription = store.getDescription,
        setDescription = function(a1) -- Line: 460; upvalues: store (val); types: a1: string
            store.updateDescription(a1)
        end,
        getAvailableTools = v12,
        getActiveTool = u211,
        getActiveSession = getActiveSession,
        getComposedEdits = u152,
        getEffectiveTTS = v15,
        beginTool = function(a1)
            -- Line: 464
            -- upvalues: registry (val), MomentsCommon (upval), fireAnalyticsEvent (upval), withCreationSession (val)
            -- upvalues: makeCreationEventFields (upval), u125 (ref), createEditSession (upval), store (val)
            -- upvalues: FFlagMomentsAvatarMomentAutoAddMusic (upval), setActiveSession (ref)
            -- types: a1: string
            local v1 = registry.get(a1)

            if v1 == nil then
                return
            end

            MomentsCommon.Analytics.reportMomentsEditToolOpened(v1.kind)

            if v1.cta.analyticsEvent ~= nil then
                fireAnalyticsEvent(v1.cta.analyticsEvent, withCreationSession(makeCreationEventFields.makeToolField(v1)))
            end

            if v1.presentation == "InstantAction" then
                if v1.apply ~= nil then
                    v1.apply(u125)
                end

                return
            end

            local createSession = v1.createSession
            local v2 = if createSession == nil then createEditSession() else createSession()

            if v1.step ~= nil and not store.navigate(v1.step) then
                return
            end

            if FFlagMomentsAvatarMomentAutoAddMusic and a1 == "music" then
                local v3 = store.getMusicAutoAdd(false)

                if v3 ~= nil and v3.status == "pending" then
                    store.setMusicAutoAdd(nil)
                end
            end

            v2.begin(store.getEditsMap(false)[a1])
            setActiveSession(v2)
        end,
        commitActiveTool = function()
            -- Line: 507
            -- upvalues: getActiveSession (ref), u211 (val), store (val), CreationFlowState (upval), u125 (ref)
            -- upvalues: GetFFlagMomentsTTSStartTimePositioning (upval), u152 (val), clampTtsStartTime (upval)
            -- upvalues: fireAnalyticsEvent (upval), withCreationSession (val), makeCreationEventFields (upval)
            -- upvalues: setActiveSession (ref)
            local v1 = getActiveSession(false)
            local v2 = u211(false)

            if v1 ~= nil and v2 ~= nil then
                local v3
                local v4 = v1.commit()

                if v2.onCommit ~= nil and v2.onCommit(v4, u125) == false then
                    return
                end

                store.setCommittedEdit(v2.kind, v4)

                if GetFFlagMomentsTTSStartTimePositioning
                    and v2.kind == "trim"
                    and v4 ~= nil
                    and v4.startTime ~= nil
                    and v4.endTime ~= nil then
                    v3 = v4.endTime - v4.startTime
                    local tts = u152(false).tts

                    if tts ~= nil and tts.startTime ~= nil and v3 > 0 then
                        local v5 = clampTtsStartTime(tts.startTime, v3)

                        if v5 ~= tts.startTime then
                            local v6 = table.clone(tts)
                            v6.startTime = v5

                            store.setCommittedEdit("voice", v6)
                        end
                    end
                end

                v3 = true

                if v2.toEdits ~= nil then
                    v3 = next(v2.toEdits(v4)) ~= nil
                end

                if v2.cta.commitAnalyticsEvent ~= nil then
                    if not v2.cta.commitRequiresEdit or v3 then
                        fireAnalyticsEvent(v2.cta.commitAnalyticsEvent, withCreationSession(makeCreationEventFields.makeToolField(v2)))
                    end
                end

                setActiveSession(nil)
                store.navigate(CreationFlowState.Preview)

                return
            end

            store.navigate(CreationFlowState.Preview)
        end,
        saveActiveTool = function() -- Line: 557; upvalues: getActiveSession (ref), u211 (val), store (val)
            local v1 = getActiveSession(false)
            local v2 = u211(false)

            if v1 ~= nil and v2 ~= nil then
                store.setCommittedEdit(v2.kind, (v1.commit()))
            end
        end,
        clearActiveTool = function() -- Line: 572; upvalues: getActiveSession (ref), u211 (val), ttsAudio (ref)
            local v1 = getActiveSession(false)
            local v2 = u211(false)

            if v2 == nil then
                return
            end

            if v1 ~= nil then
                v1.update(nil)
            end

            if v2.kind == "voice" and ttsAudio ~= nil then
                ttsAudio.reset()
            end
        end,
        discardActiveTool = function()
            -- Line: 586
            -- upvalues: getActiveSession (ref), u211 (val), ttsAudio (ref), u152 (val), fireAnalyticsEvent (upval)
            -- upvalues: withCreationSession (val), makeCreationEventFields (upval), MomentsCommon (upval)
            -- upvalues: setActiveSession (ref), store (val), CreationFlowState (upval)
            local v1 = getActiveSession(false)
            local v2 = u211(false)

            if v1 ~= nil then
                v1.discard()
            end

            if v2 ~= nil and v2.kind == "voice" and ttsAudio ~= nil then
                local tts = u152(false).tts

                if tts == nil or tts.text == nil or tts.text == "" then
                    ttsAudio.reset()
                else
                    ttsAudio.generate(tts.text, tts.voiceId)
                end
            end

            if v2 ~= nil and v2.cta.cancelAnalyticsEvent ~= nil then
                fireAnalyticsEvent(v2.cta.cancelAnalyticsEvent, withCreationSession(makeCreationEventFields.makeToolField(v2)))
            end

            if v2 ~= nil then
                MomentsCommon.Analytics.reportMomentsEditToolAbandoned(v2.kind)
            end

            setActiveSession(nil)
            store.navigate(CreationFlowState.Preview)
        end,
        updateCommittedEdit = function(a1, a2) -- Line: 622; upvalues: store (val); types: a1: string
            store.setCommittedEdit(a1, a2)
        end,
        onDisabledToolActivated = function(a1)
            -- Line: 1095
            -- upvalues: GetFFlagEnableMomentTextGeneration (upval), getIsGenerating (ref), host (val)
            -- types: a1: string
            if GetFFlagEnableMomentTextGeneration()
                and a1 == "text"
                and getIsGenerating(false)
                and host.onGenerateTextManualEditBlocked ~= nil then
                host.onGenerateTextManualEditBlocked()
            end
        end,
        getActiveModal = v4,
        showModal = function(a1) -- Line: 386; upvalues: u134 (val)
            u134(a1)
        end,
        dismissModal = dismissModal,
        getVoiceCoachmarkDismissed = v1,
        dismissVoiceCoachmark = function() -- Line: 394; upvalues: u188 (val)
            u188(true)
        end,
        getSelectedVoiceId = v10,
        setSelectedVoiceId = v11,
        getIsPublishing = u142,
        publish = function()
            -- Line: 745
            -- upvalues: FFlagMomentsRenderCreatePostStatus (upval), u142 (ref), store (val), host (val), u134 (val)
            -- upvalues: DialogType (upval), dismissModal (val), FFlagMomentsCreationSkipPublishWithoutCapture (upval)
            -- upvalues: a1 (val), u328 (ref), FFlagMomentsAvatarMomentAutoAddMusic (upval)
            -- upvalues: FFlagMomentsTTSDraftRestore (upval), FFlagMomentTextGenerationFilteredSignal (upval)
            -- upvalues: emitGeneratedTextFeedback (val), SessionManager (upval), FunnelEventNames (upval)
            -- upvalues: preview (val), FFlagMomentsCommentsCreatorControl (upval), u152 (val), Cryo (upval)
            -- upvalues: makeCreationEventFields (upval), EventNames (upval), GetFFlagEnableMomentTextGeneration (upval)
            -- upvalues: GetFFlagMomentsTTSAudioOverlay (upval), FFlagMomentsTTSPublishMetadataEdits (upval)
            -- upvalues: FFlagMomentsTTSVoiceSelector (upval), GetFFlagMomentsTTSStartTimePositioning (upval)
            -- upvalues: ttsAudio (ref), FFlagMomentsTextOverlayV2Redesign (upval), makeMusicAutoAddPublishFields (val)
            -- upvalues: fireAnalyticsEvent (upval), MomentsCommon (upval), settlePublishResult (val), dismiss (val)
            local v1, v2, v3, v4, v5, v6, v7

            if FFlagMomentsRenderCreatePostStatus and u142(false) then
                return
            end

            local v8 = store.getDescription(false)

            if host.isTextFiltered ~= nil and host.isTextFiltered(v8) then
                u134({modalType = DialogType.TextFiltered, modalProps = {onConfirm = dismissModal}})
                return
            end

            if FFlagMomentsCreationSkipPublishWithoutCapture and store.getSelectedCapture(false) == nil then
                return
            end

            if host.publishDebounceSeconds ~= nil then
                v2 = if a1.clock == nil then os.clock() else a1.clock()

                if not (v2 - u328 < host.publishDebounceSeconds) then
                    u328 = v2
                    v1 = true
                else
                    v1 = false
                end
            else
                v1 = true
            end

            if not v1 then
                return
            end

            if FFlagMomentsAvatarMomentAutoAddMusic then
                v1 = store.getMusicAutoAdd(false)

                if v1 ~= nil and v1.status == "pending" then
                    store.setMusicAutoAdd(nil)
                end
            end

            if FFlagMomentsTTSDraftRestore and store.getPendingRestoredVoice(false) ~= nil then
                store.setPendingRestoredVoice(nil)
                store.setCommittedEdit("voice", nil)
            end

            if FFlagMomentTextGenerationFilteredSignal then
                v1 = store.getGeneratedTextFeedback(false)

                if v1 ~= nil then
                    emitGeneratedTextFeedback(v1)
                end
            end

            v1 = SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow)
            v2 = nil

            if host.createMoment ~= nil then
                v3 = preview.playback.getTimeLength(false)
                v2 = if not FFlagMomentsCommentsCreatorControl then
                    host.createMoment(store.getSelectedCapture(false), u152(false), v8, v1, v3)
                else
                    host.createMoment(store.getSelectedCapture(false), u152(false), v8, v1, v3, store.getCommentsEnabled(false))
            end

            v3 = Cryo.Dictionary.join(makeCreationEventFields.makeStepField(EventNames.MomentsEditingFlowPublished), makeCreationEventFields.makeCreationBaseFields(v1))

            if GetFFlagEnableMomentTextGeneration() then
                v4 = store.getTextOverlayEdits(false)
                local text = if v4 == nil then nil else if v4[1] == nil then nil else v4[1].text
                v3 = Cryo.Dictionary.join(v3, makeCreationEventFields.makeGeneratedTextOutcomeFields(store.getGeneratedDescription(false), v8, store.getGeneratedSummary(false), text))
            end

            v4 = GetFFlagMomentsTTSAudioOverlay and FFlagMomentsTTSPublishMetadataEdits

            if FFlagMomentsTTSVoiceSelector and not v4 then
                local tts = u152(false).tts

                if tts ~= nil then
                    v3 = Cryo.Dictionary.join(
                        v3,
                        {voiceId = tostring(tts.voiceId)}
                    )
                end
            end

            if GetFFlagMomentsTTSAudioOverlay and GetFFlagMomentsTTSStartTimePositioning and not v4 then
                v5 = u152(false)
                local tts_2 = v5.tts

                if tts_2 ~= nil then
                    v6 = tts_2.startTime or 0
                    v7 = if v5.trim == nil then
                        preview.playback.getTimeLength(false)
                    else
                        v5.trim.endTime - v5.trim.startTime
                    v3 = Cryo.Dictionary.join(
                        v3,
                        {
                            ttsStartTimeSeconds = tostring(v6),
                            ttsVideoDurationSeconds = tostring(v7),
                            ttsStartTimeFraction = tostring(if not (v7 > 0) then 0 else v6 / v7),
                        }
                    )
                end
            end

            if v4 then
                v5 = u152(false)
                local tts_3 = v5.tts

                if tts_3 ~= nil then
                    v6 = if v5.trim == nil then
                        preview.playback.getTimeLength(false)
                    else
                        v5.trim.endTime - v5.trim.startTime
                    v7 = nil

                    if ttsAudio ~= nil
                        and (ttsAudio.getLoadedText(false)) == tts_3.text
                        and (ttsAudio.getLoadedVoiceId(false)) == tts_3.voiceId then
                        v7 = ttsAudio.getTimeLength(false)
                    end

                    v3 = Cryo.Dictionary.join(v3, makeCreationEventFields.makeVoicePublishSummaryFields(tts_3, v6, v7))
                end
            end

            if FFlagMomentsTextOverlayV2Redesign then
                local textOverlays = u152(false).textOverlays
                v3 = Cryo.Dictionary.join(v3, makeCreationEventFields.makeTextOverlayPublishSummaryFields(textOverlays and textOverlays[1]))
            end

            if FFlagMomentsAvatarMomentAutoAddMusic then
                v3 = Cryo.Dictionary.join(v3, (makeMusicAutoAddPublishFields()))
            end

            fireAnalyticsEvent(EventNames.MomentsEditingFlowPublished, v3)
            MomentsCommon.Analytics.reportMomentsCreationStep("published")

            local Analytics = MomentsCommon.Analytics
            local v9 = u152(false)
            v6 = 0

            if v9.music ~= nil then
                v6 = v6 + 1
                Analytics.reportMomentsPublishedWithEdit("music")
            end

            if v9.trim ~= nil then
                v6 = v6 + 1
                Analytics.reportMomentsPublishedWithEdit("trim")
            end

            if v9.textOverlays ~= nil and #v9.textOverlays > 0 then
                v6 = v6 + 1
                Analytics.reportMomentsPublishedWithEdit("text_overlay")
            end

            if v9.stickerOverlays ~= nil and #v9.stickerOverlays > 0 then
                v6 = v6 + 1
                Analytics.reportMomentsPublishedWithEdit("sticker")
            end

            if v8 ~= nil and v8 ~= "" then
                v6 = v6 + 1
                Analytics.reportMomentsPublishedWithEdit("description")
            end

            if GetFFlagMomentsTTSAudioOverlay and v9.tts ~= nil then
                v6 = v6 + 1
                Analytics.reportMomentsPublishedWithEdit("tts")
            end

            Analytics.reportMomentsPublishedEditCount(v6)

            v7 = store.getSelectedCapture(false)

            if v7 ~= nil then
                Analytics.reportMomentsPublishedByCaptureType(if v7.CaptureType ~= Enum.CaptureType.Video then if v7.CaptureType ~= Enum.CaptureType.Screenshot then "unknown" else "screenshot" else "video")
            end

            if FFlagMomentsRenderCreatePostStatus then
                settlePublishResult(v2)
                return
            end

            dismiss()
        end,
        exit = function()
            -- Line: 1103
            -- upvalues: makeCreationEventFields (upval), EventNames (upval)
            -- upvalues: FFlagMomentsCreationGalleryExitAnalytics (upval), store (val), fireAnalyticsEvent (upval)
            -- upvalues: withCreationSession (val), dismiss (val)
            local v1 = makeCreationEventFields.makeStepField(EventNames.MomentsEditingFlowExited)

            if FFlagMomentsCreationGalleryExitAnalytics then
                local v2 = store.getSelectedCapture(false)
                local getGalleryPickedCapture = store.getGalleryPickedCapture
                local v3 = if getGalleryPickedCapture == nil then nil else getGalleryPickedCapture(false)
                v1.endReason = if v2 ~= nil then
                    if v2 ~= v3 then "exited_preselected" else "discarded_after_select"
                else
                    "closed_before_select"
            end

            fireAnalyticsEvent(EventNames.MomentsEditingFlowExited, withCreationSession(v1))
            dismiss()
        end,
        generateText = function(a1)
            -- Line: 961
            -- upvalues: getIsGenerating (ref), host (val), store (val), GetFFlagEnableMomentTextGeneration (upval)
            -- upvalues: setIsGenerating (ref), setActiveGeneration (ref)
            -- upvalues: FFlagMomentTextGenerationFilteredSignal (upval), fireAnalyticsEvent (upval), EventNames (upval)
            -- upvalues: withCreationSession (val), MomentsCommon (upval), makeDefaultTextOverlayEdit (upval)
            -- upvalues: GetFFlagMomentsGenerateTextInTextOverlay (upval), getActiveSession (ref), u211 (val)
            -- types: a1: string?
            local v1

            if getIsGenerating(false) or host.generateMomentText == nil then
                return
            end

            local v2 = store.getSelectedCapture(false)

            if v2 == nil then
                return
            end

            if GetFFlagEnableMomentTextGeneration() and host.onGenerateTextWillReplaceInput ~= nil then
                v1 = store.getTextOverlayEdits(false)

                if v1 ~= nil and #v1 > 0 then
                    host.onGenerateTextWillReplaceInput()
                end
            end

            setIsGenerating(true)

            v1 = host.generateMomentText(v2, a1)

            if v1 == nil then
                setIsGenerating(false)
                return
            end

            if GetFFlagEnableMomentTextGeneration() then
                setActiveGeneration({promise = v1, capture = v2})
            end

            ;(v1:andThen(function(a1)
                -- Line: 988
                -- upvalues: GetFFlagEnableMomentTextGeneration (upval), setActiveGeneration (upval)
                -- upvalues: FFlagMomentTextGenerationFilteredSignal (upval), fireAnalyticsEvent (upval)
                -- upvalues: EventNames (upval), withCreationSession (upval), MomentsCommon (upval), host (upval)
                -- upvalues: setIsGenerating (upval), store (upval), makeDefaultTextOverlayEdit (upval)
                -- upvalues: GetFFlagMomentsGenerateTextInTextOverlay (upval), getActiveSession (upval), u211 (upval)
                if GetFFlagEnableMomentTextGeneration() then
                    setActiveGeneration(nil)
                end

                if FFlagMomentTextGenerationFilteredSignal
                    and a1 ~= nil
                    and a1.error == "CONTENT_FILTERED" then
                    fireAnalyticsEvent(
                        EventNames.EditingFlowGenerateTextFiltered,
                        withCreationSession({})
                    )

                    MomentsCommon.Analytics.reportMomentsGenerateText("filtered")

                    if host.onGenerateTextFiltered ~= nil then
                        host.onGenerateTextFiltered()
                    end

                    setIsGenerating(false)

                    return
                end

                if a1 ~= nil and a1.error == nil then
                    if a1.summary ~= nil and a1.summary ~= "" then
                        local v1
                        local v2 = store.getTextOverlayEdits(false)
                        local v3 = if v2 == nil then nil else v2[1]
                        local v4 = if not GetFFlagEnableMomentTextGeneration() then
                            makeDefaultTextOverlayEdit()
                        else
                            if v3 == nil then makeDefaultTextOverlayEdit() else table.clone(v3)
                        v4.text = a1.summary

                        if v2 == nil then
                            v1 = {v4}
                        elseif #v2 ~= 0 then
                            v1 = table.clone(v2)
                            v1[1] = v4
                        else
                            v1 = {v4}
                        end

                        store.updateTextOverlayEdits(v1)

                        if GetFFlagMomentsGenerateTextInTextOverlay() then
                            local v5 = getActiveSession(false)
                            local v6 = u211(false)

                            if v5 ~= nil and v6 ~= nil and v6.kind == "text" then
                                local v7 = v5.getDraft(false)
                                local v8 = v7 and v7[1]

                                if v8 == nil then
                                    v5.update(v1)
                                else
                                    local v9 = table.clone(v8)
                                    v9.text = a1.summary

                                    v5.update({v9})
                                end
                            end
                        end

                        if GetFFlagEnableMomentTextGeneration() then
                            store.setGeneratedSummary(a1.summary)
                        end
                    end

                    if a1.description ~= nil and a1.description ~= "" then
                        store.updateDescription(a1.description)

                        if FFlagMomentTextGenerationFilteredSignal or GetFFlagEnableMomentTextGeneration() then
                            store.setGeneratedDescription(a1.description)
                            store.setGenerationToken(a1.generationToken)
                            store.setGeneratedTextFeedback(nil)
                        end
                    end

                    fireAnalyticsEvent(
                        EventNames.EditingFlowGenerateTextSucceeded,
                        withCreationSession({})
                    )

                    MomentsCommon.Analytics.reportMomentsGenerateText("succeeded")

                    if host.onGenerateTextSuccess ~= nil then
                        host.onGenerateTextSuccess()
                    end

                    setIsGenerating(false)

                    return
                end

                fireAnalyticsEvent(
                    EventNames.EditingFlowGenerateTextFailed,
                    withCreationSession({})
                )

                MomentsCommon.Analytics.reportMomentsGenerateText("failed")

                if host.onGenerateTextFailure ~= nil then
                    host.onGenerateTextFailure()
                end

                setIsGenerating(false)
            end)):catch(function()
                -- Line: 1079
                -- upvalues: GetFFlagEnableMomentTextGeneration (upval), setActiveGeneration (upval)
                -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), withCreationSession (upval)
                -- upvalues: MomentsCommon (upval), host (upval), setIsGenerating (upval)
                if GetFFlagEnableMomentTextGeneration() then
                    setActiveGeneration(nil)
                end

                fireAnalyticsEvent(
                    EventNames.EditingFlowGenerateTextFailed,
                    withCreationSession({})
                )

                MomentsCommon.Analytics.reportMomentsGenerateText("failed")

                if host.onGenerateTextFailure ~= nil then
                    host.onGenerateTextFailure()
                end

                setIsGenerating(false)
            end)
        end,
        getIsGenerating = getIsGenerating,
        getCanGenerateText = function(a1) -- Line: 950; upvalues: host (val), FFlagMomentsTextOverlayOnPhotos (upval), store (val)
            if host.generateMomentText == nil then
                return false
            end

            if not FFlagMomentsTextOverlayOnPhotos then
                return true
            end

            local v1 = store.getSelectedCapture(false)
            local v2 = false

            if v1 ~= nil then
                v2 = v1.CaptureType == Enum.CaptureType.Video
            end

            return v2
        end,
        submitGeneratedTextFeedback = function(a1)
            -- Line: 682
            -- upvalues: FFlagMomentTextGenerationFilteredSignal (upval), store (val), emitGeneratedTextFeedback (val)
            -- types: a1: string
            if not FFlagMomentTextGenerationFilteredSignal then
                return
            end

            if a1 ~= "policy_violation" then
                store.setGeneratedTextFeedback(a1)
                return
            end

            store.setGeneratedTextFeedback(nil)
            emitGeneratedTextFeedback(a1)
        end,
        preview = preview,
        ttsAudio = ttsAudio,
        ttsAudioParent = host.ttsAudioParent,
    }

    return u125
end