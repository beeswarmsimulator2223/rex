-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnableVoiceChatMuteForVideoCaptures
-- Decompile time: 0.44 ms

return function() -- Line: 1
    return game:GetEngineFeature("EnableVideoCaptureApiLua")
        and not game:GetEngineFeature("ReenableMomentsVoice")
end