-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Shared.computeFocusAngleAboveCenterRad
-- Decompile time: 0.52 ms

local Constants = require(script.Parent.Parent.Constants)
return function(a1) -- Line: 14; upvalues: Constants (val); types: a1: table
    return (math.atan2(a1.viewportHeightPix / 2 - (a1.cutoutTopOffsetPix + a1.cutoutDiameterPix / 2), a1.viewportHeightPix / 2 / math.tan((math.rad(a1.cameraFieldOfViewDeg or Constants.CameraFieldOfViewDeg)) / 2)))
end