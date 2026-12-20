-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.StopVideoCapture
-- Decompile time: 0.68 ms

local CaptureService = game:GetService("CaptureService")
local EngineFeature = game:GetEngineFeature("EnableVideoCaptureApiLua")

return function() -- Line: 5; upvalues: EngineFeature (val), CaptureService (val)
    return function(a1) -- Line: 6; upvalues: EngineFeature (upval), CaptureService (upval)
        if EngineFeature then
            CaptureService:StopVideoCaptureInternal()
        end
    end
end