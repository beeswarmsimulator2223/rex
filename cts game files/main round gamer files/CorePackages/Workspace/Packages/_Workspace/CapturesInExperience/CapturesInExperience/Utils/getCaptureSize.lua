-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.getCaptureSize
-- Decompile time: 0.70 ms

local CaptureService = game:GetService("CaptureService")
return function(a1) -- Line: 3; upvalues: CaptureService (val)
    local success, err = pcall(function() -- Line: 4; upvalues: CaptureService (upval), a1 (val)
        return CaptureService:GetCaptureSizeAsync(a1)
    end)

    if success and err ~= Vector2.new(0, 0) then
        return err
    end

    return nil
end