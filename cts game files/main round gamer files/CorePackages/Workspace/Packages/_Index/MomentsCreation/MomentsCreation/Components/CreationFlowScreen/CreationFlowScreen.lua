-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.CreationFlowScreen.CreationFlowScreen
-- Decompile time: 139.47 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local FoundationProvider = Foundation.FoundationProvider
local Icon = Foundation.Icon
local View = Foundation.View
local ColorMode = Foundation.Enums.ColorMode
local useCallback = React.useCallback
local useEffect = React.useEffect
local useMemo = React.useMemo
local useRef = React.useRef
local useTokens = Foundation.Hooks.useTokens
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useFormFactor = MomentsCommon.Hooks.useFormFactor
local useToggleState = MomentsCommon.Hooks.useToggleState
local FormFactor = MomentsCommon.Enums.FormFactor
local GradientBackdrop = MomentsCommon.Components.GradientBackdrop
local EventNames = MomentsCommon.Analytics.EventNames
local SessionManager = MomentsCommon.Analytics.SessionManager
local FunnelEventNames = MomentsCommon.Analytics.FunnelEventNames
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local isAvatarMoment = require(MomentsCreation.Utils.isAvatarMoment)
local GetFFlagEnableMomentTextGeneration = MomentsCommon.Flags.GetFFlagEnableMomentTextGeneration
local GetFFlagMomentsCreationSaveDraft = MomentsCommon.Flags.GetFFlagMomentsCreationSaveDraft
local useSignalState = SignalsReact.useSignalState
local CreationController = require(MomentsCreation.CreationController)
local CreationControllerProvider = CreationController.CreationControllerProvider
local useCreationController = CreationController.useCreationController
local useAutoDismissState = require(MomentsCreation.Hooks.useAutoDismissState)
local useDraftRestoreEffect = require(MomentsCreation.Hooks.useDraftRestoreEffect)
local useDraftSaveEffect = require(MomentsCreation.Hooks.useDraftSaveEffect)
local useRestoredVoiceoverCheck = require(MomentsCreation.Hooks.useRestoredVoiceoverCheck)
local useDescriptionKeyboardInset = require(MomentsCreation.Hooks.useDescriptionKeyboardInset)
local GetFFlagMomentsStickerButton = MomentsCommon.Flags.GetFFlagMomentsStickerButton
local GetFFlagMomentsTTSAudioOverlay = require(MomentsCreation.Flags.GetFFlagMomentsTTSAudioOverlay)
local FFlagMomentsReframeTool = require(MomentsCreation.Flags.FFlagMomentsReframeTool)
local GetFFlagMomentsTTSCoachmark = require(MomentsCreation.Flags.GetFFlagMomentsTTSCoachmark)
local FFlagMomentsTTSDraftRestore = require(MomentsCreation.Flags.FFlagMomentsTTSDraftRestore)
local GetFFlagMomentsCreationCloseButtonZIndexFix = require(MomentsCreation.Flags.GetFFlagMomentsCreationCloseButtonZIndexFix)
local FFlagMomentsCreationToolsIxpEnabled = require(MomentsCreation.Flags.FFlagMomentsCreationToolsIxpEnabled)
local FFlagMomentsCreationMusicEditorRedesign = require(MomentsCreation.Flags.FFlagMomentsCreationMusicEditorRedesign)
local FFlagMomentsTextOverlayTopNav = require(MomentsCreation.Flags.FFlagMomentsTextOverlayTopNav)
local FFlagMomentsCreationCompactPanelSquareCorners = require(MomentsCreation.Flags.FFlagMomentsCreationCompactPanelSquareCorners)
local FStringMomentsCreationToolsIxpLayer = require(MomentsCreation.Flags.FStringMomentsCreationToolsIxpLayer)
local FFlagMomentsCreationToolsIxpEnabled2 = require(MomentsCreation.Flags.FFlagMomentsCreationToolsIxpEnabled2)
local FStringMomentsCreationToolsIxpLayer2 = require(MomentsCreation.Flags.FStringMomentsCreationToolsIxpLayer2)
local FFlagMomentsCreationToolsIxpEnabled3 = require(MomentsCreation.Flags.FFlagMomentsCreationToolsIxpEnabled3)
local FStringMomentsCreationToolsIxpLayer3 = require(MomentsCreation.Flags.FStringMomentsCreationToolsIxpLayer3)
local FFlagMomentsTextOverlayDragToDeleteRefinement = require(MomentsCreation.Flags.FFlagMomentsTextOverlayDragToDeleteRefinement)
local FFlagMomentsCreationGalleryExitAnalytics = MomentsCommon.Flags.FFlagMomentsCreationGalleryExitAnalytics
local FFlagMomentsCreateAvatarPosts = require(Parent.SharedFlags).FFlagMomentsCreateAvatarPosts
local FFlagMomentsRenderCreatePostStatus = require(Parent.SharedFlags).FFlagMomentsRenderCreatePostStatus
local FFlagMomentsAvatarLookPublishErrors = require(Parent.SharedFlags).FFlagMomentsAvatarLookPublishErrors
local logMomentsLayerExposure = MomentsCommon.Utils.logMomentsLayerExposure
local StepStub = require(script.Parent.StepStub)
local CreationFlowState = require(MomentsCreation.Enums.CreationFlowState)
local DialogType = require(MomentsCreation.Enums.DialogType)
local DockedEditorContext = require(MomentsCreation.Contexts.DockedEditorContext)

require(MomentsCreation.Types.CreationFlowTypes)

local CaptureView = require(MomentsCreation.Components.CaptureView)
local CreationMediaProvider = require(MomentsCreation.Components.CreationMediaProvider)
local DescriptionView = require(MomentsCreation.Components.DescriptionView)
local EditCTABar = require(MomentsCreation.Components.EditCTABar)
local GalleryView = require(MomentsCreation.Components.GalleryView)
local PlaybackControls = require(MomentsCreation.Components.PlaybackControls)
local PreviewView = require(MomentsCreation.Components.PreviewView)
local ExitConfirmationDialog = require(MomentsCreation.Components.Dialogs.ExitConfirmationDialog)
local TextFilteredDialog = require(MomentsCreation.Components.Dialogs.TextFilteredDialog)
local GenerateTextOptionsDialog = require(MomentsCreation.Components.Dialogs.GenerateTextOptionsDialog)
local VoiceoverErrorDialog = require(MomentsCreation.Components.Dialogs.VoiceoverErrorDialog)
local VoiceoverDeleteConfirmDialog = require(MomentsCreation.Components.Dialogs.VoiceoverDeleteConfirmDialog)
local ReframeDiscardDialog = require(MomentsCreation.Components.Dialogs.ReframeDiscardDialog)
local VoiceSelectorDialog = require(MomentsCreation.Components.Dialogs.VoiceSelectorDialog)
local VoiceBackControls = require(MomentsCreation.Components.Voice.VoiceBackControls)
local sampleCaptures = require(MomentsCreation.Capture.sampleCaptures)
local publishMoment = require(MomentsCreation.Upload.publishMoment)
local isTextFiltered = require(MomentsCreation.Moderation.isTextFiltered)
local MusicChip = require(MomentsCreation.Components.MusicChip)
local u281 = require(Parent.MomentsCommon.isStudio)()
local u283 = if not u281 then {} else sampleCaptures
local u287 = Vector2.new(1120, 920)

local function noopActivated() -- Line: 144
end

local u289 = {affordance = Foundation.Enums.StateLayerAffordance.None}

local function GallerySourceView(a1)
    -- Line: 151
    -- upvalues: useSignalState (val), React (val), GalleryView (val)
    -- types: a1: table
    local captureSource = a1.captureSource
    return React.createElement(
        GalleryView,
        {
            captures = useSignalState(captureSource.getCaptures),
            layoutOrder = a1.layoutOrder,
            onCaptureSelected = a1.onCaptureSelected,
            onNextCallback = a1.onNextCallback,
            selectedCapture = a1.selectedCapture,
            hasMoreCaptures = not (useSignalState(captureSource.getIsFinished)),
            onShowMore = captureSource.fetchMore,
        }
    )
end

local function CreationFlowContent(a1)
    -- Line: 173
    -- upvalues: useCreationController (val), GetFFlagMomentsCreationSaveDraft (val), useDraftRestoreEffect (val)
    -- upvalues: useDraftSaveEffect (val), FFlagMomentsTTSDraftRestore (val), useRestoredVoiceoverCheck (val)
    -- upvalues: useDeviceInsets (val), useTokens (val), useFormFactor (val), useToggleState (val)
    -- upvalues: useAutoDismissState (val), useSignalState (val), FFlagMomentsCreateAvatarPosts (val)
    -- upvalues: isAvatarMoment (val), FFlagMomentsRenderCreatePostStatus (val), useDescriptionKeyboardInset (val)
    -- upvalues: CreationFlowState (val), GetFFlagMomentsTTSAudioOverlay (val), FFlagMomentsReframeTool (val)
    -- upvalues: React (val), useCallback (val), FFlagMomentsCreationMusicEditorRedesign (val), useMemo (val)
    -- upvalues: SessionManager (val), FunnelEventNames (val), Cryo (val), makeCreationEventFields (val)
    -- upvalues: fireAnalyticsEvent (val), EventNames (val), DialogType (val), useRef (val), useEffect (val)
    -- upvalues: FFlagMomentsCreationGalleryExitAnalytics (val), u283 (val), GetFFlagMomentsStickerButton (val)
    -- upvalues: FFlagMomentsCreationToolsIxpEnabled (val), logMomentsLayerExposure (val)
    -- upvalues: FStringMomentsCreationToolsIxpLayer (val), FFlagMomentsCreationToolsIxpEnabled2 (val)
    -- upvalues: FStringMomentsCreationToolsIxpLayer2 (val), FFlagMomentsCreationToolsIxpEnabled3 (val)
    -- upvalues: FStringMomentsCreationToolsIxpLayer3 (val), ExitConfirmationDialog (val), TextFilteredDialog (val)
    -- upvalues: GenerateTextOptionsDialog (val), VoiceoverErrorDialog (val), VoiceoverDeleteConfirmDialog (val)
    -- upvalues: VoiceSelectorDialog (val), ReframeDiscardDialog (val), StepStub (val), Signals (val)
    -- upvalues: FFlagMomentsTextOverlayDragToDeleteRefinement (val), MomentsCreation (val), View (val), u289 (val)
    -- upvalues: FFlagMomentsCreationCompactPanelSquareCorners (val), FormFactor (val), u287 (val), noopActivated (val)
    -- upvalues: VoiceBackControls (val), FFlagMomentsTextOverlayTopNav (val)
    -- upvalues: GetFFlagMomentsCreationCloseButtonZIndexFix (val), Icon (val), Foundation (val), CaptureView (val)
    -- upvalues: GradientBackdrop (val), MusicChip (val), PlaybackControls (val), EditCTABar (val)
    -- upvalues: GetFFlagEnableMomentTextGeneration (val), GetFFlagMomentsTTSCoachmark (val), GallerySourceView (val)
    -- upvalues: GalleryView (val), PreviewView (val), DescriptionView (val), DockedEditorContext (val)
    -- upvalues: CreationMediaProvider (val)
    local AvatarMomentContainer, Fit, Overlay, captureSource, createElement, createElement_15, createElement_16,
        createElement_19, createElement_2, createElement_20, createElement_23, createElement_24, createElement_3,
        createElement_6, createElement_7, createElement_8, createElement_9, flowStepFields, music, u104, u122, u123,
        u2, u229, u24, u27, u294, u298, u302, u31, u322, u34, u40, u48, u51, u54, u80, u89, v1, v2, v3, v4, v5, v6,
        v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28,
        v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50,
        v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, withCreationSession
    local dispatch = 0

    while true do
        if dispatch < 77 then
            if dispatch < 38 then
                if dispatch < 19 then
                    if dispatch < 9 then
                        if dispatch < 4 then
                            if dispatch < 2 then
                                if dispatch < 1 then
                                    u2 = useCreationController()
                                    dispatch = if not GetFFlagMomentsCreationSaveDraft() then 3 else 1
                                else
                                    useDraftRestoreEffect(a1.captureSource, a1.disableDrafts)
                                    useDraftSaveEffect(a1.disableDrafts)

                                    dispatch = if not FFlagMomentsTTSDraftRestore then 3 else 2
                                end
                            elseif dispatch < 3 then
                                useRestoredVoiceoverCheck(u2)

                                dispatch = 3
                            else
                                v6 = useDeviceInsets()
                                v16 = useTokens()
                                v27 = useFormFactor()
                                u24 = useToggleState(false)
                                v45, u27 = useAutoDismissState()
                                u31 = useSignalState(u2.getStep)
                                u34 = useSignalState(u2.getSelectedCapture)
                                dispatch = if not FFlagMomentsCreateAvatarPosts then 6 else 4
                            end
                        elseif dispatch < 6 then
                            if dispatch < 5 then
                                dispatch = if not isAvatarMoment(u34) then 6 else 5
                            else
                                u40 = u34
                                dispatch = 7
                            end
                        elseif dispatch < 7 then
                            u40 = nil
                            dispatch = 7
                        elseif dispatch < 8 then
                            v1 = useSignalState(u2.getComposedEdits)
                            u48 = useSignalState(u2.getAvailableTools)
                            u51 = useSignalState(u2.getActiveTool)
                            u54 = useSignalState(u2.getActiveModal)
                            v2 = useSignalState(u2.getIsGenerating)
                            dispatch = if not FFlagMomentsRenderCreatePostStatus then 9 else 8
                        else
                            v3 = useSignalState(u2.getIsPublishing)
                            dispatch = 10
                        end
                    elseif dispatch < 14 then
                        if dispatch < 11 then
                            if dispatch < 10 then
                                v3 = nil
                                dispatch = 10
                            else
                                music = v1.music
                                v4 = useDescriptionKeyboardInset
                                v5 = true
                                dispatch = if u31 == CreationFlowState.Description then 15 else 11
                            end
                        elseif dispatch < 12 then
                            v5 = GetFFlagMomentsTTSAudioOverlay
                            dispatch = if not v5 then 15 else 12
                        elseif dispatch < 13 then
                            dispatch = if u31 == CreationFlowState.Voice then 14 else 13
                        else
                            v5 = false
                            dispatch = 15
                        end
                    elseif dispatch < 16 then
                        if dispatch < 15 then
                            v5 = true
                            dispatch = 15
                        else
                            v4, u80 = v4(v5)
                            v7 = false
                            u104 = nil
                            v8 = u80
                            dispatch = if not FFlagMomentsReframeTool then 27 else 16
                        end
                    elseif dispatch < 17 then
                        v9, u89 = React.useState(false)
                        v11 = false
                        dispatch = if u51 == nil then 21 else 17
                    elseif dispatch < 18 then
                        v11 = false
                        dispatch = if u51.layout ~= "SidePanel" then 21 else 18
                    else
                        dispatch = if u31 == u51.step then 20 else 19
                    end
                elseif dispatch < 28 then
                    if dispatch < 23 then
                        if dispatch < 21 then
                            v11 = not (dispatch < 20)
                            dispatch = 21
                        elseif dispatch < 22 then
                            v7 = v11
                            dispatch = if v7 then 23 else 22
                        else
                            u104 = nil
                            dispatch = 26
                        end
                    elseif dispatch < 25 then
                        if dispatch < 24 then
                            dispatch = if not v9 then 25 else 24
                        else
                            u104 = "Beside"
                            dispatch = 26
                        end
                    elseif dispatch < 26 then
                        u104 = "Below"
                        dispatch = 26
                    elseif dispatch < 27 then
                        v13 = {u80}
                        v8 = useCallback(
                            function(a1) -- Line: 226; upvalues: u80 (val), u89 (val); types: a1: userdata
                                u80(a1)
                                u89(760 <= a1.AbsoluteSize.X)
                            end,
                            v13
                        )
                        dispatch = 27
                    else
                        u123 = 0
                        v10 = nil
                        dispatch = if not FFlagMomentsCreationMusicEditorRedesign then 29 else 28
                    end
                elseif dispatch < 33 then
                    if dispatch < 30 then
                        if dispatch < 29 then
                            v11, u122 = React.useState(0)
                            u123 = v11
                            v15 = {u122}
                            v10 = useMemo(
                                function() -- Line: 240; upvalues: u122 (val)
                                    return {setDockedEditorHeight = u122}
                                end,
                                v15
                            )
                            dispatch = 29
                        else
                            captureSource = a1.captureSource
                            v14 = {u2, u27}
                            v12 = useCallback(
                                function(a1) -- Line: 249; upvalues: u2 (val), u27 (val)
                                    u2.selectCapture(a1)
                                    u27()
                                end,
                                v14
                            )

                            function withCreationSession(a1)
                                -- Line: 257
                                -- upvalues: SessionManager (upval), FunnelEventNames (upval), Cryo (upval)
                                -- upvalues: makeCreationEventFields (upval)
                                -- types: a1: table
                                return Cryo.Dictionary.join(a1, makeCreationEventFields.makeCreationBaseFields((SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow))))
                            end

                            function flowStepFields()
                                -- Line: 266
                                -- upvalues: withCreationSession (val), makeCreationEventFields (upval), u2 (val)
                                return withCreationSession(makeCreationEventFields.makeStepFieldFromState((u2.getStep(false))))
                            end

                            v18 = {u2, u27}
                            v15 = useCallback(
                                function()
                                    -- Line: 271
                                    -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), flowStepFields (val)
                                    -- upvalues: u2 (val), CreationFlowState (upval), u27 (val)
                                    -- upvalues: withCreationSession (val), makeCreationEventFields (upval)
                                    fireAnalyticsEvent(EventNames.EditingFlowNextButtonPressed, flowStepFields())
                                    u2.navigate(CreationFlowState.Preview)
                                    u27()
                                    fireAnalyticsEvent(EventNames.MomentsEditingFlowContinueToEditButtonPressed, withCreationSession(makeCreationEventFields.makeStepField(EventNames.MomentsEditingFlowContinueToEditButtonPressed)))
                                end,
                                v18
                            )
                            v19 = {u2, u24.disable}
                            v17 = useCallback(
                                function()
                                    -- Line: 284
                                    -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), flowStepFields (val)
                                    -- upvalues: u2 (val), CreationFlowState (upval), u24 (val)
                                    -- upvalues: withCreationSession (val), makeCreationEventFields (upval)
                                    fireAnalyticsEvent(EventNames.EditingFlowNextButtonPressed, flowStepFields())
                                    u2.navigate(CreationFlowState.Description)
                                    u24.disable()
                                    fireAnalyticsEvent(EventNames.MomentsEditingFlowContinueToDescriptionButtonPressed, withCreationSession(makeCreationEventFields.makeStepField(EventNames.MomentsEditingFlowContinueToDescriptionButtonPressed)))
                                end,
                                v19
                            )
                            v20 = {u2}
                            v18 = useCallback(
                                function()
                                    -- Line: 297
                                    -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), flowStepFields (val)
                                    -- upvalues: u2 (val), CreationFlowState (upval)
                                    fireAnalyticsEvent(EventNames.EditingFlowReturnButtonPressed, flowStepFields())
                                    u2.navigate(CreationFlowState.Preview)
                                end,
                                v20
                            )
                            v21 = {u2}
                            v19 = useCallback(
                                function(a1) -- Line: 302; upvalues: u2 (val); types: a1: string
                                    u2.beginTool(a1)
                                end,
                                v21
                            )
                            v22 = {u2}
                            v20 = useCallback(
                                function() -- Line: 306; upvalues: u2 (val)
                                    u2.beginTool("music")
                                end,
                                v22
                            )
                            v23 = {u2}
                            v21 = useCallback(
                                function() -- Line: 310; upvalues: u2 (val)
                                    u2.updateCommittedEdit("music", nil)
                                end,
                                v23
                            )
                            v24 = {u2, u24.disable}
                            v22 = useCallback(
                                function()
                                    -- Line: 314
                                    -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), flowStepFields (val)
                                    -- upvalues: u2 (val), DialogType (upval), u24 (val)
                                    fireAnalyticsEvent(EventNames.EditingFlowReturnButtonPressed, flowStepFields())

                                    u2.showModal({
                                        modalType = DialogType.ExitCreationConfirmation,
                                        modalProps = {
                                            onCancel = u2.dismissModal,
                                            onConfirm = function() -- Line: 320; upvalues: u2 (upval), u24 (upval)
                                                u2.dismissModal()
                                                u2.returnToGallery()
                                                u24.disable()
                                            end,
                                        },
                                    })
                                end,
                                v24
                            )
                            v25 = {u2}
                            v23 = useCallback(
                                function() -- Line: 329; upvalues: u2 (val)
                                    u2.publish()
                                end,
                                v25
                            )
                            v26 = {u2, u34}
                            v24 = useCallback(
                                function() -- Line: 333; upvalues: u34 (val), u2 (val), DialogType (upval)
                                    if u34 then
                                        u2.showModal({
                                            modalType = DialogType.ExitCreationConfirmation,
                                            modalProps = {
                                                onCancel = u2.dismissModal,
                                                onConfirm = u2.exit,
                                            },
                                        })
                                        return
                                    end

                                    u2.exit()
                                end,
                                v26
                            )
                            u229 = useRef(nil)
                            v29 = {u31, a1.disableExperimentExposure}

                            useEffect(
                                function()
                                    -- Line: 348
                                    -- upvalues: u229 (val), u31 (val), CreationFlowState (upval)
                                    -- upvalues: makeCreationEventFields (upval), EventNames (upval)
                                    -- upvalues: FFlagMomentsCreationGalleryExitAnalytics (upval), captureSource (val)
                                    -- upvalues: u283 (upval), fireAnalyticsEvent (upval), withCreationSession (val)
                                    -- upvalues: GetFFlagMomentsStickerButton (upval)
                                    -- upvalues: GetFFlagMomentsTTSAudioOverlay (upval), FFlagMomentsReframeTool (upval)
                                    -- upvalues: FFlagMomentsCreationToolsIxpEnabled (upval), a1 (val)
                                    -- upvalues: logMomentsLayerExposure (upval)
                                    -- upvalues: FStringMomentsCreationToolsIxpLayer (upval)
                                    -- upvalues: FFlagMomentsCreationToolsIxpEnabled2 (upval)
                                    -- upvalues: FStringMomentsCreationToolsIxpLayer2 (upval)
                                    -- upvalues: FFlagMomentsCreationToolsIxpEnabled3 (upval)
                                    -- upvalues: FStringMomentsCreationToolsIxpLayer3 (upval)
                                    local v1
                                    local current = u229.current
                                    u229.current = u31

                                    if u31 == CreationFlowState.Gallery then
                                        v1 = makeCreationEventFields.makeStepField(EventNames.EditingFlowGalleryPageAppear)

                                        if FFlagMomentsCreationGalleryExitAnalytics then
                                            local v2 = #(if captureSource == nil then
                                                u283
                                            else
                                                captureSource.getCaptures(false))
                                            local v3 = v2

                                            if captureSource ~= nil
                                                and captureSource.getTotalCaptureCount ~= nil then
                                                v3 = captureSource.getTotalCaptureCount(false)
                                            end

                                            v1.eligibleCaptureCount = tostring(v2)
                                            v1.totalCaptureCount = tostring(v3)
                                        end

                                        fireAnalyticsEvent(EventNames.EditingFlowGalleryPageAppear, withCreationSession(v1))

                                        return
                                    end

                                    if u31 ~= CreationFlowState.Preview then
                                        if u31 == CreationFlowState.Description then
                                            fireAnalyticsEvent(EventNames.EditingFlowPreviewPageAppear, withCreationSession(makeCreationEventFields.makeStepField(EventNames.EditingFlowPreviewPageAppear)))
                                        end

                                        return
                                    end

                                    v1 = true

                                    if current ~= CreationFlowState.Trimming then
                                        v1 = true

                                        if current ~= CreationFlowState.Music then
                                            v1 = true

                                            if current ~= CreationFlowState.TextOverlay then
                                                if GetFFlagMomentsStickerButton() then
                                                    v1 = true

                                                    if current ~= CreationFlowState.StickerOverlay then
                                                        if not GetFFlagMomentsTTSAudioOverlay then
                                                            v1 = FFlagMomentsReframeTool
                                                                and current == CreationFlowState.Reframe
                                                        else
                                                            v1 = true

                                                            if current ~= CreationFlowState.Voice then
                                                                v1 = FFlagMomentsReframeTool
                                                                    and current == CreationFlowState.Reframe
                                                            end
                                                        end
                                                    end
                                                elseif not GetFFlagMomentsTTSAudioOverlay then
                                                    v1 = FFlagMomentsReframeTool
                                                        and current == CreationFlowState.Reframe
                                                else
                                                    v1 = true

                                                    if current ~= CreationFlowState.Voice then
                                                        v1 = FFlagMomentsReframeTool
                                                            and current == CreationFlowState.Reframe
                                                    end
                                                end
                                            end
                                        end
                                    end

                                    if not v1 then
                                        fireAnalyticsEvent(EventNames.EditingFlowEditPageAppear, withCreationSession(makeCreationEventFields.makeStepField(EventNames.EditingFlowEditPageAppear)))

                                        if FFlagMomentsCreationToolsIxpEnabled
                                            and not a1.disableExperimentExposure then
                                            logMomentsLayerExposure(FStringMomentsCreationToolsIxpLayer)
                                        end

                                        if FFlagMomentsCreationToolsIxpEnabled2
                                            and not a1.disableExperimentExposure then
                                            logMomentsLayerExposure(FStringMomentsCreationToolsIxpLayer2)
                                        end

                                        if FFlagMomentsCreationToolsIxpEnabled3
                                            and not a1.disableExperimentExposure then
                                            logMomentsLayerExposure(FStringMomentsCreationToolsIxpLayer3)
                                        end
                                    end
                                end,
                                v29
                            )

                            v29 = {u31, u24.disable}
                            useEffect(
                                function() -- Line: 404; upvalues: u31 (val), CreationFlowState (upval), u24 (val)
                                    if u31 == CreationFlowState.Gallery
                                        or u31 == CreationFlowState.Music
                                        or u31 == CreationFlowState.Description then
                                        u24.disable()
                                    end
                                end,
                                v29
                            )

                            v26 = useCallback
                            v29 = {}
                            dispatch = if not FFlagMomentsCreateAvatarPosts then 31 else 30
                        end
                    elseif dispatch < 31 then
                        v31 = u40
                        dispatch = 32
                    elseif dispatch < 32 then
                        v31 = nil
                        dispatch = 32
                    else
                        v29[1] = u54
                        v29[2] = v31
                        v26 = v26(
                            function()
                                -- Line: 414
                                -- upvalues: u54 (val), DialogType (upval), React (upval)
                                -- upvalues: ExitConfirmationDialog (upval), FFlagMomentsCreateAvatarPosts (upval)
                                -- upvalues: u40 (val), Cryo (upval), TextFilteredDialog (upval)
                                -- upvalues: GenerateTextOptionsDialog (upval), VoiceoverErrorDialog (upval)
                                -- upvalues: VoiceoverDeleteConfirmDialog (upval), VoiceSelectorDialog (upval)
                                -- upvalues: FFlagMomentsReframeTool (upval), ReframeDiscardDialog (upval)
                                if u54 and u54.modalType then
                                    if u54.modalType == DialogType.ExitCreationConfirmation then
                                        return React.createElement(
                                            ExitConfirmationDialog,
                                            if not FFlagMomentsCreateAvatarPosts or u40 == nil then
                                                u54.modalProps
                                            else
                                                Cryo.Dictionary.join(
                                                    u54.modalProps,
                                                    {bodyLocalizationKey = "Feature.Moments.Description.LeaveAvatarMomentsCreation"}
                                                )
                                        )
                                    end

                                    if u54.modalType == DialogType.TextFiltered then
                                        return React.createElement(TextFilteredDialog, u54.modalProps)
                                    end

                                    if u54.modalType == DialogType.GenerateTextOptions then
                                        return React.createElement(GenerateTextOptionsDialog, u54.modalProps)
                                    end

                                    if u54.modalType == DialogType.VoiceoverError then
                                        return React.createElement(VoiceoverErrorDialog, u54.modalProps)
                                    end

                                    if u54.modalType == DialogType.VoiceoverDelete then
                                        return React.createElement(VoiceoverDeleteConfirmDialog, u54.modalProps)
                                    end

                                    if u54.modalType == DialogType.VoiceSelector then
                                        return React.createElement(VoiceSelectorDialog, u54.modalProps)
                                    end

                                    if FFlagMomentsReframeTool
                                        and u54.modalType == DialogType.ReframeDiscard then
                                        return React.createElement(ReframeDiscardDialog, u54.modalProps)
                                    end

                                    return nil
                                end

                                return nil
                            end,
                            v29
                        )
                        v30 = {u51, u31, u2, u104}
                        v28 = useCallback(
                            function(a1)
                                -- Line: 445
                                -- upvalues: u51 (val), u31 (val), u2 (val), u104 (ref), React (upval), StepStub (upval)
                                -- types: a1: string
                                if u51 ~= nil and u51.presentation == a1 and u31 == u51.step then
                                    if u51.renderEditor ~= nil then
                                        local v1 = u51.renderEditor(u2, u104)

                                        if v1 ~= nil then
                                            return v1
                                        end
                                    end

                                    return React.createElement(
                                        StepStub(u51.kind),
                                        {}
                                    )
                                end

                                return nil
                            end,
                            v30
                        )
                        u294 = useMemo(
                            function() -- Line: 463; upvalues: Signals (upval)
                                local v1, v2 = Signals.createSignal(Vector2.zero)
                                return {getItemSize = v1, setItemSize = v2}
                            end,
                            {}
                        )
                        u298 = useMemo(
                            function() -- Line: 471; upvalues: Signals (upval)
                                local v1, v2 = Signals.createSignal(Vector2.zero)
                                return {getItemResolution = v1, setItemResolution = v2}
                            end,
                            {}
                        )
                        u302 = useMemo(
                            function() -- Line: 476; upvalues: Signals (upval)
                                local v1, v2 = Signals.createSignal(false)
                                return {get = v1, set = v2}
                            end,
                            {}
                        )
                        v32 = useSignalState(u302.get)
                        dispatch = if not FFlagMomentsTextOverlayDragToDeleteRefinement then 34 else 33
                    end
                elseif dispatch < 35 then
                    if dispatch < 34 then
                        v34 = {u31, u302}
                        useEffect(
                            function() -- Line: 485; upvalues: u302 (val)
                                u302.set(false)
                            end,
                            v34
                        )

                        dispatch = 34
                    else
                        v34 = {u294, u298, u302}
                        u322 = useMemo(
                            function() -- Line: 490; upvalues: u294 (val), u298 (val), u302 (val)
                                return {
                                    getItemSize = u294.getItemSize,
                                    getItemResolution = u298.getItemResolution,
                                    setIsOverlayDragging = u302.set,
                                }
                            end,
                            v34
                        )
                        v35 = {u294}
                        v33 = useCallback(
                            function(a1) -- Line: 498; upvalues: u294 (val); types: a1: userdata
                                u294.setItemSize(a1.AbsoluteSize)
                            end,
                            v35
                        )
                        v36 = {u298}
                        v34 = useCallback(
                            function(a1) -- Line: 502; upvalues: u298 (val); types: a1: userdata
                                u298.setItemResolution(a1)
                            end,
                            v36
                        )
                        v37 = {u48, u2, u322}
                        v35 = useMemo(
                            function() -- Line: 506; upvalues: u48 (val), u2 (val), u322 (val)
                                local v1
                                local v2 = {}

                                for i, j in u48 do
                                    if j.renderPreviewLayer ~= nil then
                                        v1 = j.kind .. "PreviewLayer"
                                        v2[v1] = (j.renderPreviewLayer(u2, u322))
                                    end
                                end

                                return v2
                            end,
                            v37
                        )
                        dispatch = if not u24.enabled then 36 else 35
                    end
                elseif dispatch < 36 then
                    Fit = Enum.ScaleType.Fit
                    dispatch = 37
                elseif dispatch < 37 then
                    Fit = Enum.ScaleType.Crop
                    dispatch = 37
                else
                    AvatarMomentContainer = require(MomentsCreation.Components.AvatarMomentContainer)
                    createElement = React.createElement
                    v38 = View
                    v39 = {
                        tag = "position-center-center anchor-center-center size-full-full",
                        testId = "moments-creation-background-scrim",
                        backgroundStyle = v16.Color.Common.Scrim,
                        onActivated = v24,
                        stateLayer = u289,
                    }
                    v40 = {}
                    createElement_2 = React.createElement
                    v41 = View
                    v42 = {testId = "moments-creation-panel"}
                    v43 = {
                        ["position-center-center anchor-center-center size-full-full bg-surface-0"] = true,
                    }
                    v44 = not FFlagMomentsCreationCompactPanelSquareCorners
                    dispatch = if v44 then 41 else 38
                end
            elseif dispatch < 57 then
                if dispatch < 47 then
                    if dispatch < 42 then
                        if dispatch < 40 then
                            if dispatch < 39 then
                                dispatch = if v27 == FormFactor.Wide then 40 else 39
                            else
                                v44 = false
                                dispatch = 41
                            end
                        elseif dispatch < 41 then
                            v44 = true
                            dispatch = 41
                        else
                            v43["radius-large"] = v44
                            v42.tag = v43
                            v43 = {}
                            dispatch = if v27 == FormFactor.Wide then 43 else 42
                        end
                    elseif dispatch < 44 then
                        if dispatch < 43 then
                            v44 = nil
                            dispatch = 46
                        else
                            dispatch = if not v7 then 45 else 44
                        end
                    elseif dispatch < 45 then
                        v44 = u287
                        dispatch = 46
                    elseif dispatch < 46 then
                        v44 = Vector2.new(600, 700)
                        dispatch = 46
                    else
                        v43.MaxSize = v44
                        v42.sizeConstraint = v43
                        v42.onActivated = noopActivated
                        v42.stateLayer = u289
                        v43 = {}
                        dispatch = if not GetFFlagMomentsTTSAudioOverlay then 49 else 47
                    end
                elseif dispatch < 52 then
                    if dispatch < 49 then
                        if dispatch < 48 then
                            dispatch = if u31 ~= CreationFlowState.Voice then 49 else 48
                        else
                            v44 = React.createElement(VoiceBackControls)
                            dispatch = 50
                        end
                    elseif dispatch < 50 then
                        v44 = nil
                        dispatch = 50
                    elseif dispatch < 51 then
                        v43.VoiceBackControls = v44
                        dispatch = if not GetFFlagMomentsTTSAudioOverlay then 52 else 51
                    else
                        dispatch = if u31 == CreationFlowState.Voice then 53 else 52
                    end
                elseif dispatch < 54 then
                    if dispatch < 53 then
                        dispatch = if not (u123 > 0) then 54 else 53
                    else
                        v44 = nil
                        dispatch = 66
                    end
                elseif dispatch < 55 then
                    dispatch = if not v7 then 56 else 55
                elseif dispatch < 56 then
                    v44 = nil
                    dispatch = 66
                else
                    dispatch = if not FFlagMomentsTextOverlayDragToDeleteRefinement then 59 else 57
                end
            elseif dispatch < 67 then
                if dispatch < 62 then
                    if dispatch < 59 then
                        if dispatch < 58 then
                            dispatch = if not v32 then 59 else 58
                        else
                            v44 = nil
                            dispatch = 66
                        end
                    elseif dispatch < 60 then
                        dispatch = if not FFlagMomentsTextOverlayTopNav then 62 else 60
                    elseif dispatch < 61 then
                        dispatch = if u31 ~= CreationFlowState.TextOverlay then 62 else 61
                    else
                        v44 = nil
                        dispatch = 66
                    end
                elseif dispatch < 64 then
                    if dispatch < 63 then
                        createElement_3 = React.createElement
                        v46 = View
                        v47 = {
                            tag = "position-top-right anchor-top-right auto-xy",
                            padding = {
                                top = UDim.new(0, v6.top + v16.Padding.Medium),
                                right = UDim.new(0, v6.right + v16.Padding.Medium),
                            },
                        }
                        dispatch = if not GetFFlagMomentsCreationCloseButtonZIndexFix then 64 else 63
                    else
                        v48 = 10
                        dispatch = 65
                    end
                elseif dispatch < 65 then
                    v48 = nil
                    dispatch = 65
                elseif dispatch < 66 then
                    v47.ZIndex = v48
                    v44 = createElement_3(
                        v46,
                        v47,
                        {
                            CloseButton = React.createElement(
                                View,
                                {
                                    LayoutOrder = 1,
                                    tag = "size-1100-1100 padding-medium radius-circle bg-over-media-0",
                                    onActivated = v24,
                                },
                                {
                                    CloseIcon = React.createElement(
                                        Icon,
                                        {
                                            name = "icons/navigation/close_small",
                                            ZIndex = 2,
                                            AnchorPoint = Vector2.new(0.5, 0.5),
                                            Position = UDim2.fromScale(0.5, 0.5),
                                            size = Foundation.Enums.IconSize.Small,
                                            style = v16.Color.ActionEmphasis.Foreground,
                                        }
                                    ),
                                }
                            ),
                        }
                    )
                    dispatch = 66
                else
                    v43.CloseButtonContainer = v44
                    createElement_6 = React.createElement
                    v46 = View
                    v47 = {tag = "size-full"}
                    dispatch = if not GetFFlagMomentsCreationCloseButtonZIndexFix then 68 else 67
                end
            elseif dispatch < 72 then
                if dispatch < 69 then
                    v48 = if dispatch < 68 then 1 else nil
                    dispatch = 69
                elseif dispatch < 70 then
                    v47.ZIndex = v48
                    v47.onAbsoluteSizeChanged = v8
                    v48 = {}
                    createElement_7 = React.createElement
                    v49 = View
                    v50 = {}
                    dispatch = if not FFlagMomentsReframeTool then 77 else 70
                elseif dispatch < 71 then
                    v51 = {}
                    dispatch = if u104 == "Beside" then 72 else 71
                else
                    v52 = false
                    dispatch = 73
                end
            elseif dispatch < 74 then
                if dispatch < 73 then
                    v52 = true
                    dispatch = 73
                else
                    v51["row align-y-top"] = v52
                    dispatch = if u104 ~= "Beside" then 75 else 74
                end
            elseif dispatch < 75 then
                v52 = false
                dispatch = 76
            elseif dispatch < 76 then
                v52 = true
                dispatch = 76
            else
                v51["col align-x-center"] = v52
                dispatch = 78
            end
        elseif dispatch < 115 then
            if dispatch < 96 then
                if dispatch < 86 then
                    if dispatch < 81 then
                        if dispatch < 79 then
                            if dispatch < 78 then
                                v51 = "col align-x-center"
                                dispatch = 78
                            else
                                v50.tag = v51
                                v50.Size = v4:map(function(a1) -- Line: 600; upvalues: u123 (ref); types: a1: number
                                    return UDim2.new(1, 0, 1, -(a1 + u123))
                                end)
                                v51 = {}
                                createElement_8 = React.createElement
                                v53 = "CanvasGroup"
                                v54 = {
                                    LayoutOrder = 1,
                                    Size = UDim2.fromScale(1, 1),
                                    BackgroundTransparency = v16.Color.None.Transparency,
                                }
                                v55 = {}
                                createElement_9 = React.createElement
                                v58 = {FlexMode = Enum.UIFlexMode.Custom}
                                dispatch = if not u34 then 80 else 79
                            end
                        else
                            v59 = if dispatch < 80 then 1 else 2
                            dispatch = 81
                        end
                    elseif dispatch < 83 then
                        if dispatch < 82 then
                            v58.ShrinkRatio = v59
                            v55.UIFlexItem = createElement_9("UIFlexItem", v58)
                            v55.UICorner = React.createElement(
                                "UICorner",
                                {CornerRadius = UDim.new(0, v16.Radius.Large)}
                            )
                            v55.ClickCapture = React.createElement(
                                View,
                                {
                                    tag = "size-full",
                                    ZIndex = 0,
                                    onActivated = u27,
                                    stateLayer = {
                                        affordance = Foundation.Enums.StateLayerAffordance.None,
                                    },
                                }
                            )
                            dispatch = if u40 ~= nil then 83 else 82
                        else
                            v56 = React.createElement(
                                CaptureView,
                                {
                                    preview = u2.preview,
                                    scaleType = Fit,
                                    onAbsoluteSizeChanged = v33,
                                    onResolutionChanged = v34,
                                    ttsAudio = u2.ttsAudio,
                                },
                                v35
                            )
                            dispatch = 84
                        end
                    elseif dispatch < 84 then
                        v56 = nil
                        dispatch = 84
                    elseif dispatch < 85 then
                        v55.CaptureView = v56
                        dispatch = if u40 == nil then 86 else 85
                    else
                        v56 = React.createElement(
                            AvatarMomentContainer,
                            {
                                preview = u2.preview,
                                avatarMoment = u40,
                                onAbsoluteSizeChanged = v33,
                                onResolutionChanged = v34,
                                ttsAudio = u2.ttsAudio,
                            },
                            v35
                        )
                        dispatch = 87
                    end
                elseif dispatch < 91 then
                    if dispatch < 88 then
                        if dispatch < 87 then
                            v56 = nil
                            dispatch = 87
                        else
                            v55.AvatarMomentView = v56
                            dispatch = if not GetFFlagMomentsTTSAudioOverlay then 90 else 88
                        end
                    elseif dispatch < 89 then
                        dispatch = if u31 ~= CreationFlowState.Voice then 90 else 89
                    else
                        v56 = if dispatch < 90 then
                            React.createElement(
                                GradientBackdrop,
                                {
                                    rotation = 90,
                                    zIndex = 2,
                                    color3 = v16.Color.Common.Scrim.Color3,
                                    size = UDim2.new(1, 0, 0.25, 0),
                                }
                            )
                        else
                            nil
                        dispatch = 91
                    end
                elseif not (dispatch < 93) then
                    dispatch = if dispatch < 94 then
                        if u31 ~= CreationFlowState.Description then 97 else 94
                    else
                        if dispatch < 95 then
                            if not FFlagMomentsTextOverlayDragToDeleteRefinement then 96 else 95
                        else
                            if v32 then 97 else 96
                elseif dispatch < 92 then
                    v55.VoiceTopScrim = v56
                    createElement_15 = React.createElement
                    v57 = View
                    v58 = {
                        tag = "col position-bottom-center anchor-bottom-center size-full-0 auto-y",
                        ZIndex = 5,
                    }
                    v59 = {}
                    createElement_16 = React.createElement
                    v61 = View
                    v62 = {
                        tag = "size-full-0 auto-y",
                        LayoutOrder = 1,
                        padding = {
                            bottom = UDim.new(0, v16.Padding.Large),
                            left = UDim.new(0, (math.max(v6.left, v16.Padding.Large))),
                            right = UDim.new(0, (math.max(v6.right, v16.Padding.Large))),
                        },
                    }
                    v63 = {}
                    dispatch = if not music then 97 else 92
                else
                    dispatch = if u31 == CreationFlowState.Preview then 94 else 93
                end
            elseif dispatch < 105 then
                if not (dispatch < 100) then
                    dispatch = if dispatch < 102 then
                        if dispatch < 101 then
                            if u31 == CreationFlowState.Gallery then 105 else 101
                        else
                            if u31 == CreationFlowState.Preview then 105 else 102
                    else
                        if dispatch < 103 then
                            if not GetFFlagMomentsTTSAudioOverlay then 104 else 103
                        else
                            if dispatch < 104 then
                                if u31 == CreationFlowState.Voice then 105 else 104
                            else
                                if not v7 then 115 else 105
                elseif dispatch < 98 then
                    v64 = if dispatch < 97 then
                        React.createElement(
                            View,
                            {tag = "position-bottom-left anchor-bottom-left auto-xy"},
                            {
                                MusicChip = React.createElement(
                                    MusicChip,
                                    {
                                        musicAssetId = music.assetId,
                                        onActivated = v20,
                                        onRemove = v21,
                                    }
                                ),
                            }
                        )
                    else
                        nil
                    dispatch = 98
                elseif dispatch < 99 then
                    v63.MusicIndicator = v64
                    v59.OtherControls = createElement_16(v61, v62, v63)
                    dispatch = if not u34 then 115 else 99
                else
                    dispatch = if u34.CaptureType ~= Enum.CaptureType.Video then 115 else 100
                end
            elseif dispatch < 110 then
                dispatch = if dispatch < 107 then
                    if dispatch < 106 then
                        if v45 then 109 else 106
                    else
                        if not GetFFlagMomentsTTSAudioOverlay then 108 else 107
                else
                    if dispatch < 108 then
                        if u31 == CreationFlowState.Voice then 109 else 108
                    else
                        if dispatch < 109 then if not v7 then 115 else 109 else if v32 then 115 else 110
            elseif dispatch < 112 then
                if dispatch < 111 then
                    createElement_19 = React.createElement
                    v61 = PlaybackControls
                    v62 = {
                        layoutOrder = 2,
                        preview = u2.preview,
                        toggleFitMode = u24.toggle,
                        isFitMode = u24.enabled,
                    }
                    dispatch = if not GetFFlagMomentsTTSAudioOverlay then 113 else 111
                else
                    dispatch = if u31 ~= CreationFlowState.Voice then 113 else 112
                end
            elseif dispatch < 113 then
                function v63(a1) -- Line: 700; upvalues: u2 (val); types: a1: number
                    local ttsAudio = u2.ttsAudio

                    if ttsAudio == nil then
                        return
                    end

                    local v1 = ttsAudio.getTimeLength(false)

                    if v1 > 0 and a1 >= 0 and a1 < v1 then
                        ttsAudio.seek(a1)
                    end
                end

                dispatch = 114
            elseif dispatch < 114 then
                v63 = nil
                dispatch = 114
            else
                v62.onSeek = v63
                v60 = createElement_19(v61, v62)
                dispatch = 116
            end
        elseif dispatch < 134 then
            if dispatch < 124 then
                if dispatch < 119 then
                    if dispatch < 117 then
                        if dispatch < 116 then
                            v60 = nil
                            dispatch = 116
                        else
                            v59.PlaybackControls = v60
                            v55.PreviewMediaOverlay = createElement_15(v57, v58, v59)
                            dispatch = if u31 ~= CreationFlowState.Preview then 132 else 117
                        end
                    elseif dispatch < 118 then
                        createElement_20 = React.createElement
                        v57 = EditCTABar
                        v58 = {zIndex = 4, tools = u48, onToolSelected = v19, showText = v45}
                        dispatch = if not v2 then 119 else 118
                    else
                        v59 = {generateText = true}
                        dispatch = 120
                    end
                elseif dispatch < 121 then
                    if dispatch < 120 then
                        v59 = nil
                        dispatch = 120
                    else
                        v58.isLoadingMap = v59
                        dispatch = if not GetFFlagEnableMomentTextGeneration() then 123 else 121
                    end
                elseif dispatch < 122 then
                    dispatch = if not v2 then 123 else 122
                else
                    v59 = if dispatch < 123 then {text = true} else nil
                    dispatch = 124
                end
            elseif dispatch < 129 then
                if dispatch < 126 then
                    if dispatch < 125 then
                        v58.isDisabledMap = v59
                        v58.onDisabledToolActivated = u2.onDisabledToolActivated
                        dispatch = if not FFlagMomentsTextOverlayDragToDeleteRefinement then 126 else 125
                    else
                        v59 = v32
                        dispatch = 127
                    end
                elseif dispatch < 127 then
                    v59 = nil
                    dispatch = 127
                elseif dispatch < 128 then
                    v58.hidden = v59
                    dispatch = if not GetFFlagMomentsTTSAudioOverlay then 130 else 128
                else
                    dispatch = if not GetFFlagMomentsTTSCoachmark() then 130 else 129
                end
            elseif dispatch < 131 then
                v59 = if dispatch < 130 then
                    require(script.Parent.makeVoiceCoachmarkConfig)(GetFFlagMomentsTTSAudioOverlay, GetFFlagMomentsTTSCoachmark())
                else
                    nil
                dispatch = 131
            elseif dispatch < 132 then
                v58.coachmark = v59
                v56 = createElement_20(v57, v58)
                dispatch = 133
            elseif dispatch < 133 then
                v56 = nil
                dispatch = 133
            else
                v55.EditCTABar = v56
                v51.PreviewContainer = createElement_8(v53, v54, v55)
                dispatch = if u31 == CreationFlowState.Gallery then 135 else 134
            end
        elseif dispatch < 144 then
            if dispatch < 139 then
                if dispatch < 136 then
                    if dispatch < 135 then
                        v52 = nil
                        dispatch = 138
                    else
                        dispatch = if captureSource == nil then 137 else 136
                    end
                elseif dispatch < 137 then
                    v52 = React.createElement(
                        GallerySourceView,
                        {
                            layoutOrder = 2,
                            captureSource = captureSource,
                            onCaptureSelected = v12,
                            onNextCallback = v15,
                            selectedCapture = u34,
                        }
                    )
                    dispatch = 138
                elseif dispatch < 138 then
                    v52 = React.createElement(
                        GalleryView,
                        {
                            layoutOrder = 2,
                            hasMoreCaptures = false,
                            captures = u283,
                            onCaptureSelected = v12,
                            onNextCallback = v15,
                            selectedCapture = u34,
                        }
                    )
                    dispatch = 138
                else
                    v51.GalleryView = v52
                    dispatch = if u31 ~= CreationFlowState.Preview then 143 else 139
                end
            elseif dispatch < 141 then
                if dispatch < 140 then
                    createElement_23 = React.createElement
                    v53 = PreviewView
                    v54 = {layoutOrder = 2, onContinueCallback = v17}
                    dispatch = if a1.excludeGallery then 141 else 140
                else
                    v55 = v22
                    dispatch = 142
                end
            elseif dispatch < 142 then
                v55 = nil
                dispatch = 142
            else
                if dispatch < 143 then
                    v54.onReturnToGalleryCallback = v55
                    v52 = createElement_23(v53, v54)
                else
                    v52 = nil
                end

                dispatch = 144
            end
        elseif dispatch < 149 then
            if dispatch < 146 then
                if dispatch < 145 then
                    v51.PreviewView = v52
                    v51.ActiveStepEditor = v28("Step")
                    dispatch = if u31 ~= CreationFlowState.Description then 149 else 145
                else
                    createElement_24 = React.createElement
                    v53 = DescriptionView
                    v54 = {layoutOrder = 2}
                    dispatch = if not FFlagMomentsRenderCreatePostStatus then 147 else 146
                end
            elseif dispatch < 147 then
                v55 = v3
                dispatch = 148
            elseif dispatch < 148 then
                v55 = nil
                dispatch = 148
            else
                v54.isPublishing = v55
                v54.onPublish = v23
                v54.onReturnToEditing = v18
                v52 = createElement_24(v53, v54)
                dispatch = 150
            end
        elseif dispatch < 151 then
            if dispatch < 150 then
                v52 = nil
                dispatch = 150
            else
                v51.DescriptionView = v52
                v48.MainView = createElement_7(v49, v50, v51)
                dispatch = if not FFlagMomentsCreationMusicEditorRedesign then 152 else 151
            end
        else
            if dispatch < 152 then
                Overlay = React.createElement(
                    DockedEditorContext.Provider,
                    {value = v10},
                    {MusicView = v28("Overlay")}
                )
            else
                if not (dispatch < 153) then
                    v48.MusicView = Overlay
                    v43.MainViewContainer = createElement_6(v46, v47, v48)
                    v40.CreationFlowView = createElement_2(v41, v42, v43)
                    v40.Modal = v26()

                    return (React.createElement(
                        CreationMediaProvider,
                        {preview = u2.preview, getSelectedCapture = u2.getSelectedCapture},
                        (createElement(v38, v39, v40))
                    ))
                end

                Overlay = v28("Overlay")
            end

            dispatch = 153
        end
    end
end

return function(a1)
    -- Line: 824
    -- upvalues: FFlagMomentsRenderCreatePostStatus (val), React (val), FFlagMomentsAvatarLookPublishErrors (val)
    -- upvalues: isTextFiltered (val), u281 (val), publishMoment (val), FoundationProvider (val), ColorMode (val)
    -- upvalues: CreationControllerProvider (val), FFlagMomentsCreateAvatarPosts (val), CreationFlowContent (val)
    -- types: a1: table
    local onExit = a1.onExit
    local host = a1.host
    local captureSource = a1.captureSource
    local canDismissCreationFlow = if not FFlagMomentsRenderCreatePostStatus then
        nil
    else
        a1.canDismissCreationFlow
    local u14 = nil

    if FFlagMomentsRenderCreatePostStatus then
        u14 = React.useRef(a1.onPublishFinished)
        u14.current = a1.onPublishFinished
    end

    local v1 = {
        host,
        onExit,
        captureSource,
        if not FFlagMomentsRenderCreatePostStatus then nil else canDismissCreationFlow,
    }
    local v2 = React.useMemo(
        function()
            -- Line: 837
            -- upvalues: host (val), onExit (val), FFlagMomentsRenderCreatePostStatus (upval)
            -- upvalues: canDismissCreationFlow (val), u14 (ref), FFlagMomentsAvatarLookPublishErrors (upval)
            -- upvalues: captureSource (val), isTextFiltered (upval), u281 (upval), publishMoment (upval)
            if host ~= nil then
                return host
            end

            return {
                exitCreationFlow = onExit,
                canDismissCreationFlow = if not FFlagMomentsRenderCreatePostStatus then nil else canDismissCreationFlow,
                onPublishFinished = if not FFlagMomentsRenderCreatePostStatus then
                    nil
                else
                    function(a1, a2)
                        -- Line: 845
                        -- upvalues: u14 (upval), FFlagMomentsAvatarLookPublishErrors (upval)
                        -- types: a1: boolean, a2: string?
                        local current = u14.current

                        if current ~= nil then
                            if FFlagMomentsAvatarLookPublishErrors and a2 ~= nil then
                                current(a1, a2)
                                return
                            end

                            current(a1)
                        end
                    end,
                captureSource = captureSource,
                isTextFiltered = isTextFiltered,
                createMoment = if not u281 then
                    publishMoment
                else
                    function(a1, a2, a3) -- Line: 859; types: a3: string
                        print((("[moments-creation] dev publish (not uploaded): \"%*\""):format(a3)))
                    end,
            }
        end,
        v1
    )

    return (React.createElement(
        FoundationProvider,
        {colorMode = ColorMode.Dark},
        {
            Root = React.createElement(
                CreationControllerProvider,
                {
                    host = v2,
                    excludeGallery = a1.excludeGallery,
                    initialAvatarMoment = if not FFlagMomentsCreateAvatarPosts then nil else a1.initialAvatarMoment,
                },
                {
                    Content = React.createElement(
                        CreationFlowContent,
                        {
                            excludeGallery = a1.excludeGallery,
                            captureSource = v2.captureSource,
                            disableDrafts = v2.disableDrafts,
                            disableExperimentExposure = v2.disableExperimentExposure,
                        }
                    ),
                }
            ),
        }
    ))
end