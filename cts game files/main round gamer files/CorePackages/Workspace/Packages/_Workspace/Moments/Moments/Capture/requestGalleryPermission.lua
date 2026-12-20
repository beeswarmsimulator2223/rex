-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Capture.requestGalleryPermission
-- Decompile time: 0.77 ms

return function(a1) -- Line: 20; types: a1: table?
    local CaptureService = a1

    if not CaptureService then
        CaptureService = game:GetService("CaptureService")
    end

    local success, err = pcall(function() -- Line: 25; upvalues: CaptureService (val)
        return CaptureService:PromptCaptureGalleryPermissionAsync(Enum.CaptureGalleryPermission.ReadAndUpload)
    end)

    return success and err == true
end