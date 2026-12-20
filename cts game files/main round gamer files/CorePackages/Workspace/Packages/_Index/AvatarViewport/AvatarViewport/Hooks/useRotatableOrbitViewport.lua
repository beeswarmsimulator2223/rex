-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarViewport.AvatarViewport.Hooks.useRotatableOrbitViewport
-- Decompile time: 3.38 ms

local AvatarViewport = script:FindFirstAncestor("AvatarViewport")
local Parent = AvatarViewport.Parent
local React = require(Parent.React)
local Constants = require(AvatarViewport.Constants)

require(AvatarViewport.Types)

local useAvatarViewportScene = require(AvatarViewport.Hooks.useAvatarViewportScene)
local useViewportModelLoader = require(AvatarViewport.Hooks.useViewportModelLoader)
local useViewportOrbitInteractions = require(AvatarViewport.Hooks.useViewportOrbitInteractions)
local useViewportGamepadOrbit = require(AvatarViewport.Hooks.useViewportGamepadOrbit)
local useOrbitHeadCamera = require(AvatarViewport.Hooks.useOrbitHeadCamera)

return function(a1)
    -- Line: 52
    -- upvalues: React (val), useAvatarViewportScene (val), useViewportOrbitInteractions (val)
    -- upvalues: useViewportGamepadOrbit (val), useViewportModelLoader (val), Constants (val), useOrbitHeadCamera (val)
    -- types: a1: table
    local u4 = React.useRef(function(a1) -- Line: 54; types: a1: table?
    end)
    local v1 = useAvatarViewportScene()
    local v2 = {}
    local committedYRotDeg = a1.committedYRotDeg or a1.initialYRotDeg
    v2.initialYRotDeg = committedYRotDeg
    v2.distanceScale = a1.distanceScale
    v2.onYRotDegChanged = a1.onYRotDegChanged
    v2.onDistanceScaleChanged = a1.onDistanceScaleChanged

    function v2.onCameraUpdateRequested() -- Line: 63; upvalues: u4 (val)
        u4.current()
    end

    local u20 = useViewportOrbitInteractions(v2)

    useViewportGamepadOrbit({
        applyYawDelta = u20.applyYawDelta,
        applyZoomGesture = u20.applyZoomGesture,
        onOrbitEnded = u20.commitYaw,
        actionName = a1.gamepadActionName,
    })

    v2 = useViewportModelLoader({
        modelSource = a1.modelSource,
        worldModelRef = v1.worldModel,
        onModelReady = function(a1_2) -- Line: 78; upvalues: u20 (val), a1 (val)
            u20.resetYaw(a1.committedYRotDeg or a1.initialYRotDeg)

            if a1.onModelReady then
                a1.onModelReady(a1_2)
            end
        end,
    })
    local useMemo = React.useMemo
    local v3 = {
        a1.baseDistance,
        a1.fieldOfViewDeg,
        a1.fieldOfViewForDistanceScaleDeg,
        a1.focusPartName,
        a1.layout,
        a1.layout.viewportHeight,
        a1.layout.cutoutTopOffset,
        a1.layout.cutoutDiameter,
    }
    local v4 = useOrbitHeadCamera({
        cameraRef = v1.camera,
        model = v2.model,
        yRotDeg = u20.yRotDeg,
        yRotDegRef = u20.yRotDegRef,
        distanceScale = a1.distanceScale,
        distanceScaleRef = u20.distanceScaleRef,
        config = useMemo(
            function() -- Line: 87; upvalues: a1 (val), Constants (upval)
                local v1 = {}
                local baseDistance = a1.baseDistance or Constants.DefaultOrbitBaseDistance
                v1.baseDistance = baseDistance
                local fieldOfViewDeg = a1.fieldOfViewDeg or Constants.DefaultOrbitFieldOfViewDeg
                v1.fieldOfViewDeg = fieldOfViewDeg
                v1.fieldOfViewForDistanceScaleDeg = a1.fieldOfViewForDistanceScaleDeg
                local focusPartName = a1.focusPartName or Constants.DefaultFocusPartName
                v1.focusPartName = focusPartName
                v1.layout = a1.layout

                return v1
            end,
            v3
        ),
        frameCloseupPreviewCamera = a1.frameCloseupPreviewCamera,
    })
    u4.current = v4.frameCamera
    local useEffect = React.useEffect
    local v5 = {a1.committedYRotDeg, u20.resetYaw}

    useEffect(
        function() -- Line: 120; upvalues: a1 (val), u20 (val)
            if a1.committedYRotDeg ~= nil then
                u20.resetYaw(a1.committedYRotDeg)
            end
        end,
        v5
    )

    return {
        refs = v1,
        inputHandlers = u20.inputHandlers,
        modelLoader = {isLoading = v2.isLoading, isReady = v2.isReady, model = v2.model},
        frameCamera = v4.frameCamera,
        resetYaw = u20.resetYaw,
    }
end