-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Utility.GetEngineFeatureSafe
-- Decompile time: 0.32 ms

return function(a1) -- Line: 8
    local success, err = pcall(function() -- Line: 9; upvalues: a1 (val)
        return game:GetEngineFeature(a1)
    end)
    return success and err
end