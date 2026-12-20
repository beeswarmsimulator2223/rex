-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Common.getAssetIdForAudioSource
-- Decompile time: 0.44 ms

return function(a1) -- Line: 1; types: a1: userdata
    return (tonumber(((if not a1:IsA("Sound") then if not a1:IsA("AudioPlayer") then nil else a1.Asset else a1.SoundId):match("rbxassetid://(.+)"))))
end