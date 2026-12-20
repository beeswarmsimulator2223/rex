-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Shared.computeCutoutFieldOfViewDeg
-- Decompile time: 0.78 ms

local Constants = require(script.Parent.Parent.Constants)
return function(a1) -- Line: 18; upvalues: Constants (val); types: a1: table
    local cameraFieldOfViewDeg = a1.cameraFieldOfViewDeg or Constants.CameraFieldOfViewDeg
    local viewportHeightPix = a1.viewportHeightPix
    local cutoutTopOffsetPix = a1.cutoutTopOffsetPix
    local cutoutDiameterPix = a1.cutoutDiameterPix
    local v1 = math.rad(cameraFieldOfViewDeg)
    local v2 = viewportHeightPix / 2 / math.tan(v1 / 2)
    local v3 = viewportHeightPix / 2 - cutoutTopOffsetPix

    return (math.deg((math.atan2(v3, v2)) - (math.atan2(v3 - cutoutDiameterPix, v2))))
end