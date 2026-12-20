-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnableAppStorageJsonCacheInABTest
-- Decompile time: 0.36 ms

game:DefineFastFlag("EnableAppStorageJsonCacheInABTest", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableAppStorageJsonCacheInABTest")
end