-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.getCaptureObject
-- Decompile time: 1.35 ms

local Parent = script.Parent.Parent
local CaptureService = require(Parent.Services.CaptureService)
local CaptureType = require(Parent.Enums.CaptureType)

require(Parent.Types)

local EngineFeature = game:GetEngineFeature("CaptureServiceGetScreenshotCaptureObject")

return function(a1) -- Line: 9; upvalues: CaptureType (val), EngineFeature (val), CaptureService (val)
    if a1.CaptureType ~= nil then
        return a1
    end

    if a1.type == CaptureType.Video then
        return a1.videoCapture
    end

    if a1.capture ~= nil then
        return a1.capture
    end

    if EngineFeature then
        return (CaptureService:GetScreenshotCaptureObject(a1.filePath))
    end

    return nil
end