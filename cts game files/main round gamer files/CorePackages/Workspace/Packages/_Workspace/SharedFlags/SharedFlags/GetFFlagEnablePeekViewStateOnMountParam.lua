-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnablePeekViewStateOnMountParam
-- Decompile time: 0.82 ms

game:DefineFastFlag("EnablePeekViewStateOnMountParam", false)
return function() -- Line: 3
    return game:GetFastFlag("EnablePeekViewStateOnMountParam")
end