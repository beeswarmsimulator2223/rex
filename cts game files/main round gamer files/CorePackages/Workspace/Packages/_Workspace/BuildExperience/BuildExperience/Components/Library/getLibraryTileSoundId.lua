-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.getLibraryTileSoundId
-- Decompile time: 0.35 ms

require(script.Parent.LibraryTypes)
return function(a1) -- Line: 3
    if a1.kind == "Sound" and a1.soundId ~= nil and a1.soundId ~= "" then
        return a1.soundId
    end

    return nil
end