-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagRemoveAssetVersionEndpoint
-- Decompile time: 0.23 ms

game:DefineFastFlag("RemoveAssetVersionEndpoint", false)
return function() -- Line: 3
    return game:GetFastFlag("RemoveAssetVersionEndpoint")
end