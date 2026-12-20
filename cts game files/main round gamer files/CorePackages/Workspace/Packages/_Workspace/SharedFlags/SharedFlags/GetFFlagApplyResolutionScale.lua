-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagApplyResolutionScale
-- Decompile time: 0.75 ms

game:DefineFastFlag("ApplyResolutionScale", false)
return function() -- Line: 3
    return game:GetFastFlag("ApplyResolutionScale")
        and game:GetEngineFeature("CanvasGroupCustomResolutionScale")
end