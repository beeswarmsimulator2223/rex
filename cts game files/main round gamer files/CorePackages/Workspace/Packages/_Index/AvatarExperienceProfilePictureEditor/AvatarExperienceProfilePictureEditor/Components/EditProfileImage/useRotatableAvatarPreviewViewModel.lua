-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.EditProfileImage.useRotatableAvatarPreviewViewModel
-- Decompile time: 1.79 ms

local Parent = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local CameraMath = require(Parent.AvatarViewport).CameraMath
local u18 = CameraMath.getYRotDegFromSliderValue(1)

return function(a1)
    -- Line: 30
    -- upvalues: Responsive (val), React (val), CameraMath (val), u18 (val)
    -- types: a1: table
    local v1 = Responsive.useLastInput()
    local v2 = not a1.isDisabled and v1 ~= Responsive.Input.Touch
    local useCallback = React.useCallback
    local v3 = {a1.distanceScale, a1.onDistanceScaleChanged}
    local v4 = useCallback(
        function() -- Line: 36; upvalues: a1 (val), CameraMath (upval)
            a1.onDistanceScaleChanged(CameraMath.adjustDistanceScaleBySliderStep(a1.distanceScale, 1))
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v5 = {a1.distanceScale, a1.onDistanceScaleChanged}
    local v6 = useCallback_2(
        function() -- Line: 42; upvalues: a1 (val), CameraMath (upval)
            a1.onDistanceScaleChanged(CameraMath.adjustDistanceScaleBySliderStep(a1.distanceScale, -1))
        end,
        v5
    )
    local useCallback_3 = React.useCallback
    local v7 = {a1.committedYRotDeg, a1.onYRotDegChanged}
    v3 = useCallback_3(
        function() -- Line: 48; upvalues: a1 (val), CameraMath (upval), u18 (upval)
            a1.onYRotDegChanged(CameraMath.clampYRotDeg(a1.committedYRotDeg + u18))
        end,
        v7
    )
    local useCallback_4 = React.useCallback
    local v8 = {a1.committedYRotDeg, a1.onYRotDegChanged}

    return {
        showCameraControlBar = v2,
        onZoomIn = v4,
        onZoomOut = v6,
        onRotateLeft = v3,
        onRotateRight = useCallback_4(
            function() -- Line: 52; upvalues: a1 (val), CameraMath (upval), u18 (upval)
                a1.onYRotDegChanged(CameraMath.clampYRotDeg(a1.committedYRotDeg - u18))
            end,
            v8
        ),
    }
end