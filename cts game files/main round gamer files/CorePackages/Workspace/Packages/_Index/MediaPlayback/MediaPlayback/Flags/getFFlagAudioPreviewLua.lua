-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaPlayback.MediaPlayback.Flags.getFFlagAudioPreviewLua
-- Decompile time: 0.38 ms

game:DefineFastFlag("AudioPreviewLua", false)
return function() -- Line: 3
    return game:GetFastFlag("AudioPreviewLua")
end