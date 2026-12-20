-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FilePicker.PhotoEngineFeatures
-- Decompile time: 0.59 ms

return {
    isReadImageContentSupported = function() -- Line: 4
        return game:GetEngineFeature("ReadImageContentAsyncEnabled")
    end,
    isLoadedFileContentSupported = function() -- Line: 8
        return game:GetEngineFeature("LoadedFileCreateDataModelContentEnabled")
    end,
    isCompressionSupported = function() -- Line: 12
        return game:GetEngineFeature("LoadedFileServiceEnabled")
            and game:GetEngineFeature("LoadedFileServiceCompressSizeLimit")
    end,
}