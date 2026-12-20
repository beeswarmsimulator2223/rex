-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FilePicker.getFilePickerService
-- Decompile time: 0.35 ms

return function() -- Line: 3
    if not game:GetEngineFeature("FilePickerServiceEnabled") then
        return nil
    end

    return game:GetService("FilePickerService")
end