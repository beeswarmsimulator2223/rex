-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Shared.frameCloseupPreviewCamera
-- Decompile time: 2.22 ms

local Parent = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent
local CFrameUtility = require(Parent.Thumbnailing).CFrameUtility
local CameraUtility = require(Parent.Thumbnailing).CameraUtility
local CharacterUtility = require(Parent.Thumbnailing).CharacterUtility
local Constants = require(script.Parent.Parent.Constants)
local computeCutoutFieldOfViewDeg = require(script.Parent.computeCutoutFieldOfViewDeg)
local computeFocusAngleAboveCenterRad = require(script.Parent.computeFocusAngleAboveCenterRad)

return function(a1)
    -- Line: 32
    -- upvalues: Constants (val), computeCutoutFieldOfViewDeg (val), computeFocusAngleAboveCenterRad (val)
    -- upvalues: CFrameUtility (val), CharacterUtility (val), CameraUtility (val)
    -- types: a1: table
    local character = a1.character
    local Head = character:FindFirstChild("Head")

    if Head and Head:IsA("BasePart") then
        local layout = a1.layout
        local fieldOfViewDeg = a1.fieldOfViewDeg or Constants.CameraFieldOfViewDeg
        local fieldOfViewForDistanceScaleDeg = a1.fieldOfViewForDistanceScaleDeg
            or computeCutoutFieldOfViewDeg({
                viewportHeightPix = layout.viewportHeight,
                cutoutTopOffsetPix = layout.cutoutTopOffset,
                cutoutDiameterPix = layout.cutoutDiameter,
                cameraFieldOfViewDeg = fieldOfViewDeg,
            })
        local v1 = computeFocusAngleAboveCenterRad({
            viewportHeightPix = layout.viewportHeight,
            cutoutTopOffsetPix = layout.cutoutTopOffset,
            cutoutDiameterPix = layout.cutoutDiameter,
            cameraFieldOfViewDeg = fieldOfViewDeg,
        })
        local v2 = CFrameUtility.CalculateTargetCFrame(Head.CFrame)
        local v3, v4 = CharacterUtility.CalculateHeadExtents(character, v2)
        local v5 = (CameraUtility.CalculateBaseDistanceToCamera(math.rad(fieldOfViewForDistanceScaleDeg), v3, v4, CameraUtility.DefaultHeadMarginScale))
            * a1.distanceScale
        local v6 = v2 + Vector3.new(0, (v3.Y + v4.Y) / 2, 0)

        return (CFrame.lookAt((v6 * (CFrame.Angles(0, math.rad(a1.yRotDeg), 0)) * (CFrame.new(0, 0, -v5))).Position, v6.Position))
            * CFrame.fromEulerAnglesXYZ(-v1, 0, 0)
    end

    return nil
end