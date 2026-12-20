-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders.Snapshot3D.loadSnapshot
-- Decompile time: 0.49 ms

local CaptureService = game:GetService("CaptureService")
return function(a1) -- Line: 47; upvalues: CaptureService (val); types: a1: string
    local v1 = CaptureService
    local ScreenshotCaptureObject = v1:GetScreenshotCaptureObject(a1)

    if ScreenshotCaptureObject == nil then
        error("Snapshot3D: args.capturePath is not a screenshot the gallery has listed")
    end

    local v2 = v1:LoadSnapshotAsync(ScreenshotCaptureObject)

    if v2 == nil then
        error("Snapshot3D: the screenshot at args.capturePath has no snapshot")
    end

    return v2
end