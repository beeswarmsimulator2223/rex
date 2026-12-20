-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.EditProfileImage.RotatableAvatarPreview
-- Decompile time: 7.66 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AvatarViewport = require(Parent.AvatarViewport)
local applyCloseupPreviewPose = require(AvatarExperienceProfilePictureEditor.Shared.applyCloseupPreviewPose)
local frameCloseupPreviewCamera = require(AvatarExperienceProfilePictureEditor.Shared.frameCloseupPreviewCamera)
local PreviewCutoutOverlay = require(script.Parent.PreviewCutoutOverlay)
local ProfilePictureCameraControlBar = require(script.Parent.ProfilePictureCameraControlBar)
local useRotatableAvatarPreviewViewModel = require(script.Parent.useRotatableAvatarPreviewViewModel)
local FFlagEditProfileImageCameraControlBar = require(AvatarExperienceProfilePictureEditor.Flags.FFlagEditProfileImageCameraControlBar)
local FFlagEditProfileImageRigTypeOverride = (require(Parent.SharedFlags)).FFlagEditProfileImageRigTypeOverride
local View = Foundation.View
local Loading = Foundation.Loading
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local CameraMath = AvatarViewport.CameraMath
local useRotatableOrbitViewport = AvatarViewport.useRotatableOrbitViewport
local AvatarViewportScene = AvatarViewport.AvatarViewportScene
local ViewportInteractionOverlay = AvatarViewport.ViewportInteractionOverlay

local function stopAnimatorTracks(a1) -- Line: 55; types: a1: userdata?
    if not a1 then
        return
    end

    for i, j in a1:GetPlayingAnimationTracks() do
        j:Stop(0)
    end
end

return function(a1)
    -- Line: 64
    -- upvalues: useTokens (val), CameraMath (val), FFlagEditProfileImageCameraControlBar (val)
    -- upvalues: useRotatableAvatarPreviewViewModel (val), React (val), frameCloseupPreviewCamera (val)
    -- upvalues: FFlagEditProfileImageRigTypeOverride (val), AvatarViewport (val), useRotatableOrbitViewport (val)
    -- upvalues: applyCloseupPreviewPose (val), View (val), AvatarViewportScene (val), PreviewCutoutOverlay (val)
    -- upvalues: Loading (val), IconSize (val), ProfilePictureCameraControlBar (val), ViewportInteractionOverlay (val)
    -- types: a1: table
    local v1 = useTokens()
    local cutoutSize = a1.cutoutSize
    local width = a1.width
    local height = a1.height
    local cutoutTopOffset = a1.cutoutTopOffset
    local v2 = CameraMath.clampDistanceScale(a1.distanceScale)
    local v3 = nil

    if FFlagEditProfileImageCameraControlBar then
        v3 = useRotatableAvatarPreviewViewModel({
            isDisabled = a1.isCameraControlBarDisabled,
            distanceScale = v2,
            committedYRotDeg = a1.committedYRotDeg,
            onDistanceScaleChanged = a1.onDistanceScaleChanged,
            onYRotDegChanged = a1.onYRotDegChanged,
        })
    end

    local v4 = {height, cutoutTopOffset, cutoutSize}
    local u31 = React.useMemo(
        function() -- Line: 83; upvalues: height (val), cutoutTopOffset (val), cutoutSize (val)
            return {
                viewportHeight = height,
                cutoutTopOffset = cutoutTopOffset,
                cutoutDiameter = cutoutSize,
            }
        end,
        v4
    )
    local v5 = {u31}
    local v6 = React.useMemo(
        function() -- Line: 93; upvalues: frameCloseupPreviewCamera (upval), u31 (val)
            return function(a1) -- Line: 94; upvalues: frameCloseupPreviewCamera (upval), u31 (upval)
                return frameCloseupPreviewCamera({
                    character = a1.character,
                    yRotDeg = a1.yRotDeg,
                    distanceScale = a1.distanceScale,
                    layout = u31,
                    fieldOfViewDeg = a1.config.fieldOfViewDeg,
                    fieldOfViewForDistanceScaleDeg = a1.config.fieldOfViewForDistanceScaleDeg,
                })
            end
        end,
        v5
    )
    local u41 = React.useRef(0)
    local useMemo_3 = React.useMemo
    local v7 = {
        a1.userId,
        if not FFlagEditProfileImageRigTypeOverride then nil else a1.rigTypeOverride or false,
    }
    local u70 = useRotatableOrbitViewport({
        gamepadActionName = "EditProfileRotatableAvatarPreviewOrbit",
        modelSource = useMemo_3(
            function()
                -- Line: 109
                -- upvalues: FFlagEditProfileImageRigTypeOverride (upval), a1 (val), AvatarViewport (upval)
                if FFlagEditProfileImageRigTypeOverride and a1.rigTypeOverride then
                    return AvatarViewport.ModelSources.fromUserIdWithRigType(a1.userId, a1.rigTypeOverride)
                end

                return AvatarViewport.ModelSources.fromUserId(a1.userId)
            end,
            v7
        ),
        distanceScale = v2,
        fieldOfViewDeg = a1.fieldOfViewDeg,
        fieldOfViewForDistanceScaleDeg = a1.fieldOfViewForDistanceScaleDeg,
        committedYRotDeg = a1.committedYRotDeg,
        onYRotDegChanged = a1.onYRotDegChanged,
        onDistanceScaleChanged = a1.onDistanceScaleChanged,
        layout = u31,
        frameCloseupPreviewCamera = v6,
    })
    local useEffect = React.useEffect
    local v8 = {
        a1.emoteAssetId,
        u70.modelLoader.isReady,
        u70.modelLoader.model,
        u70.frameCamera,
    }

    useEffect(
        function() -- Line: 135; upvalues: u70 (val), u41 (val), a1 (val), applyCloseupPreviewPose (upval)
            if u70.modelLoader.isReady and u70.modelLoader.model then
                local v1 = u41
                v1.current = v1.current + 1
                local current = u41.current
                local model = u70.modelLoader.model
                local emoteAssetId = a1.emoteAssetId

                task.spawn(function()
                    -- Line: 145
                    -- upvalues: model (val), applyCloseupPreviewPose (upval), emoteAssetId (val), u41 (upval)
                    -- upvalues: current (val), u70 (upval)
                    local Humanoid = model:FindFirstChildOfClass("Humanoid")
                    local Animator = if not Humanoid then nil else Humanoid:FindFirstChildOfClass("Animator")

                    if Animator then
                        for i, j in Animator:GetPlayingAnimationTracks() do
                            j:Stop(0)
                        end
                    end

                    applyCloseupPreviewPose(model, emoteAssetId)

                    if u41.current ~= current then
                        return
                    end

                    u70.frameCamera({tween = true})
                end)

                return function() -- Line: 156; upvalues: u41 (upval)
                    local v1 = u41
                    v1.current = v1.current + 1
                end
            end
        end,
        v8
    )

    local Surface_300 = v1.Color.Surface.Surface_300
    local Color3 = Surface_300.Color3
    v8 = Surface_300.Transparency or 0
    local v9 = math.max(0, (math.floor((width - cutoutSize) / 2 + 0.5)))
    local createElement = React.createElement
    local v10 = {}
    local v11 = if not a1.fillContainer then
        UDim2.fromOffset(width, height)
    else
        UDim2.fromScale(1, 1)
    v10.Size = v11
    v10.backgroundStyle = Surface_300
    v11 = {
        Viewport = React.createElement(
            AvatarViewportScene,
            {
                size = UDim2.fromScale(1, 1),
                backgroundColor3 = Color3,
                backgroundTransparency = v8,
                refs = u70.refs,
            }
        ),
    }
    v11.CutoutOverlay = React.createElement(
        PreviewCutoutOverlay,
        {
            width = width,
            height = height,
            cutoutSize = cutoutSize,
            cutoutTopOffset = cutoutTopOffset,
            frameImage = a1.frameImage,
        }
    )
    v11.LoadingSpinner = if not u70.modelLoader.isLoading then
        nil
    else
        React.createElement(
            View,
            {tag = "align-x-center align-y-center size-full", ZIndex = 5},
            {
                Spinner = React.createElement(
                    Loading,
                    {size = IconSize.Large}
                ),
            }
        )
    v11.CameraControlBar = if not v3 or not v3.showCameraControlBar then
        nil
    else
        React.createElement(
            ProfilePictureCameraControlBar,
            {
                zIndex = 6,
                topOffset = cutoutTopOffset,
                onZoomIn = v3.onZoomIn,
                onZoomOut = v3.onZoomOut,
                onRotateLeft = v3.onRotateLeft,
                onRotateRight = v3.onRotateRight,
            }
        )
    v11.InteractionOverlay = React.createElement(
        ViewportInteractionOverlay,
        {
            name = "InteractionOverlay",
            zIndex = 5,
            size = UDim2.fromOffset(cutoutSize, cutoutSize),
            position = UDim2.fromOffset(v9, cutoutTopOffset),
            inputHandlers = u70.inputHandlers,
        }
    )

    return createElement(View, v10, v11)
end