-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Reframe.useReframePanelViewModel
-- Decompile time: 5.00 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local DialogType = require(MomentsCreation.Enums.DialogType)

require(MomentsCreation.Components.Reframe.ReframePanelView)
require(MomentsCreation.Reframe.createReframeSession)
require(MomentsCreation.Types.CreationFlowTypes)

local reframeModes = require(MomentsCreation.Reframe.reframeModes)
local useCreationFlowStrings = require(MomentsCreation.Hooks.useCreationFlowStrings)
local useCallback = React.useCallback
local useMemo = React.useMemo
local useSignalState = SignalsReact.useSignalState
local u43 = {
    original = "ReframeModeOriginal",
    follow = "ReframeModeFollow",
    front = "ReframeModeFront",
    above = "ReframeModeAbove",
    orbit = "ReframeModeOrbit",
    drone = "ReframeModeDrone",
    action = "ReframeModeAction",
}

return function(a1)
    -- Line: 44
    -- upvalues: useCreationFlowStrings (val), useMemo (val), Signals (val), useSignalState (val), reframeModes (val)
    -- upvalues: useCallback (val), DialogType (val), u43 (val)
    local v1 = useCreationFlowStrings()
    local playback = a1.preview.playback
    local v2 = {a1}
    local DEFAULT_DRAFT = useSignalState(
        (useMemo(
            function() -- Line: 48; upvalues: Signals (upval), a1 (val)
                return Signals.createComputed(function(a1_2) -- Line: 49; upvalues: a1 (upval)
                    local v1 = a1.getActiveSession(a1_2)

                    if v1 ~= nil then
                        return (v1.getDraft(a1_2))
                    end

                    return nil
                end)
            end,
            v2
        ))
    )
        or reframeModes.DEFAULT_DRAFT
    v2 = useSignalState(playback.getDuration)
    local v3 = if not (v2 > 0) then nil else v2
    local v4 = {a1}
    local u28 = useCallback(
        function(a1_2) -- Line: 59; upvalues: a1 (val), reframeModes (upval); types: a1_2: function
            local v1 = a1.getActiveSession(false)

            if v1 == nil then
                return
            end

            v1.update(a1_2(v1.getDraft(false) or reframeModes.DEFAULT_DRAFT))
        end,
        v4
    )
    local v5 = {u28}
    local v6 = useCallback(
        function(a1) -- Line: 67; upvalues: reframeModes (upval), u28 (val); types: a1: string
            if table.find(reframeModes.CROPS, a1) == nil then
                return
            end

            u28(function(a1_2) -- Line: 71; upvalues: a1 (val)
                return {
                    crop = a1,
                    mode = a1_2.mode,
                    distance = a1_2.distance,
                    reverse = a1_2.reverse,
                }
            end)
        end,
        v5
    )
    local v7 = {u28}
    v4 = useCallback(
        function(a1) -- Line: 81; upvalues: u28 (val), reframeModes (upval); types: a1: string
            u28(function(a1_2) -- Line: 82; upvalues: reframeModes (upval), a1 (val)
                return reframeModes.withMode(a1_2, a1)
            end)
        end,
        v7
    )
    local v8 = {u28}
    v5 = useCallback(
        function(a1) -- Line: 87; upvalues: u28 (val); types: a1: number
            u28(function(a1_2) -- Line: 88; upvalues: a1 (val)
                return {
                    crop = a1_2.crop,
                    mode = a1_2.mode,
                    distance = math.clamp(a1, 0, 1),
                    reverse = a1_2.reverse,
                }
            end)
        end,
        v8
    )
    local v9 = {u28}
    v7 = useCallback(
        function(a1) -- Line: 98; upvalues: u28 (val); types: a1: boolean
            u28(function(a1_2) -- Line: 99; upvalues: a1 (val)
                return {
                    crop = a1_2.crop,
                    mode = a1_2.mode,
                    distance = a1_2.distance,
                    reverse = a1,
                }
            end)
        end,
        v9
    )
    local v10 = {u28}
    v8 = useCallback(
        function() -- Line: 109; upvalues: u28 (val), reframeModes (upval)
            u28(reframeModes.withReset)
        end,
        v10
    )
    local v11 = {a1}
    v9 = useCallback(
        function() -- Line: 113; upvalues: a1 (val), reframeModes (upval), DialogType (upval)
            local v1 = a1.getActiveSession(false)

            if v1 ~= nil
                and not reframeModes.framesTheSame(v1.getDraft(false), v1.getBaseline()) then
                a1.showModal({
                    modalType = DialogType.ReframeDiscard,
                    modalProps = {
                        onConfirm = function() -- Line: 124; upvalues: a1 (upval)
                            a1.dismissModal()
                            a1.discardActiveTool()
                        end,
                        onCancel = a1.dismissModal,
                    },
                })
                return
            end

            a1.discardActiveTool()
        end,
        v11
    )
    local v12 = {a1}
    v10 = useCallback(
        function() -- Line: 133; upvalues: a1 (val), reframeModes (upval)
            local v1 = a1.getActiveSession(false)

            if v1 ~= nil and v1.getDraft(false) == nil then
                v1.update(reframeModes.DEFAULT_DRAFT)
            end

            a1.commitActiveTool()
        end,
        v12
    )
    v11 = {}

    for i, j in reframeModes.CROPS do
        table.insert(
            v11,
            {id = j, label = j}
        )
    end

    v12 = {}
    local v13 = nil
    local v14 = nil

    for k, n in reframeModes.MODES, v13, v14 do
        table.insert(
            v12,
            {
                id = n.id,
                label = v1[u43[n.id]],
                icon = n.icon,
                isDisabled = if not reframeModes.isModeEnabled(n.id, v3) then true else nil,
            }
        )
    end

    local v15 = reframeModes.hasAdjustments(DEFAULT_DRAFT.mode)

    return {
        status = "ready",
        strings = {
            title = v1.ReframeTitle,
            save = v1.GeneralCtaSave,
            cropHeading = v1.ReframeCropHeading,
            cameraHeading = v1.ReframeCameraHeading,
            adjustHeading = v1.ReframeAdjustHeading,
            reset = v1.ReframeReset,
            distance = v1.ReframeDistance,
            distanceClose = v1.ReframeDistanceClose,
            distanceFar = v1.ReframeDistanceFar,
            reverseDirection = v1.ReframeReverseDirection,
        },
        crops = v11,
        selectedCrop = DEFAULT_DRAFT.crop,
        onCropSelected = v6,
        modes = v12,
        selectedMode = DEFAULT_DRAFT.mode,
        onModeSelected = v4,
        showAdjustments = v15,
        showDistance = v15,
        distance = DEFAULT_DRAFT.distance,
        onDistanceChanged = v5,
        showReverse = reframeModes.isReversible(DEFAULT_DRAFT.mode),
        isReversed = DEFAULT_DRAFT.reverse,
        onReverseChanged = v7,
        showReset = v15 and reframeModes.isAdjusted(DEFAULT_DRAFT),
        onReset = v8,
        onBack = v9,
        onSave = v10,
    }
end