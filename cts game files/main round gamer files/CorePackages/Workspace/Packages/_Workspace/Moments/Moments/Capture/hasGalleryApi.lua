-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Capture.hasGalleryApi
-- Decompile time: 0.68 ms

return function() -- Line: 8
    local success, err = pcall(function() -- Line: 9
        local CaptureService = game:GetService("CaptureService")
        local v1 = false

        if CaptureService ~= nil then
            v1 = CaptureService.PromptCaptureGalleryPermissionAsync ~= nil
        end

        return v1
    end)
    return success and err == true
end