-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FilePicker.getLoadedFileService
-- Decompile time: 0.40 ms

return function() -- Line: 47
    if not game:GetEngineFeature("LoadedFileServiceEnabled") then
        return nil
    end

    return (game:GetService("LoadedFileService"))
end