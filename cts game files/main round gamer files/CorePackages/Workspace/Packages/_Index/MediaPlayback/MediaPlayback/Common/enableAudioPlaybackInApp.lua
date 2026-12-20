-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaPlayback.MediaPlayback.Common.enableAudioPlaybackInApp
-- Decompile time: 0.58 ms

local SoundService = game:GetService("SoundService")
return function() -- Line: 25; upvalues: SoundService (val)
    if game:GetEngineFeature("SoundServiceSetSoundEnabled") then
        SoundService:SetSoundEnabled(true)
    end
end