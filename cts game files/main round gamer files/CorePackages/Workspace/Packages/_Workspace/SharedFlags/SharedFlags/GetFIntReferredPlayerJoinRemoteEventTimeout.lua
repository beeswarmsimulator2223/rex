-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFIntReferredPlayerJoinRemoteEventTimeout
-- Decompile time: 0.61 ms

game:DefineFastInt("ReferredPlayerJoinRemoteEventTimeout", 5)
return function() -- Line: 3
    return game:GetFastInt("ReferredPlayerJoinRemoteEventTimeout")
end