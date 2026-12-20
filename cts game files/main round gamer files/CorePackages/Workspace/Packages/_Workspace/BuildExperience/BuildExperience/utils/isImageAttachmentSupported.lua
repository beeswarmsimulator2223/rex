-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.isImageAttachmentSupported
-- Decompile time: 0.87 ms

local CaptureService = game:GetService("CaptureService")
return function() -- Line: 3; upvalues: CaptureService (val)
    local success, err = pcall(function() -- Line: 4; upvalues: CaptureService (upval)
        local EngineFeature = game:GetEngineFeature("CaptureServiceStartUploadCoreScriptBypass")

        if EngineFeature then
            EngineFeature = false

            if CaptureService.ReadCapturesFromGalleryAsync ~= nil then
                EngineFeature = false

                if CaptureService.StartUploadCaptureAsync ~= nil then
                    EngineFeature = CaptureService.CheckUploadCaptureStatusAsync ~= nil
                end
            end
        end

        return EngineFeature
    end)
    return success and err == true
end