-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.StartVideoCapture
-- Decompile time: 0.60 ms

local CaptureService = game:GetService("CaptureService")
local EngineFeature = game:GetEngineFeature("EnableVideoCaptureApiLua")

return function() -- Line: 5; upvalues: EngineFeature (val), CaptureService (val)
    return function(a1) -- Line: 6; upvalues: EngineFeature (upval), CaptureService (upval)
        if EngineFeature then
            CaptureService:StartVideoCaptureInternalAsync()
        end
    end
end