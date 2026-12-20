-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Flags.GetFIntMomentsNonInfiniteScrollLimit
-- Decompile time: 0.25 ms

game:DefineFastInt("MomentsNonInfiniteScrollLimit", 20)
return function() -- Line: 9
    return game:GetFastInt("MomentsNonInfiniteScrollLimit")
end