-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnableReferredPlayerJoinRemoteEventForAll
-- Decompile time: 1.12 ms

game:DefineFastFlag("EnableReferredPlayerJoinRemoteEventForAll", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableReferredPlayerJoinRemoteEventForAll")
end