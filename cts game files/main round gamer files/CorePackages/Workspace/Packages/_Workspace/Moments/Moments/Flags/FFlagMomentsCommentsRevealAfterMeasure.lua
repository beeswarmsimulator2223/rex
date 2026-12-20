-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Flags.FFlagMomentsCommentsRevealAfterMeasure
-- Decompile time: 0.61 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
return game:DefineFastFlag("MomentsCommentsRevealAfterMeasure", false)
    and require(Parent.SharedFlags).FFlagMomentsComments