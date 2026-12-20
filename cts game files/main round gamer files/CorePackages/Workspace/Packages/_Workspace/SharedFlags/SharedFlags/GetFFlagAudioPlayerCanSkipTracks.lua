-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagAudioPlayerCanSkipTracks
-- Decompile time: 0.98 ms

game:DefineFastFlag("AudioPlayerCanSkipTracks", false)
return function() -- Line: 3
    return game:GetFastFlag("AudioPlayerCanSkipTracks")
end