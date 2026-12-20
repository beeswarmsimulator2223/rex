-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Flags.FFlagMomentsCommentLevelEvents
-- Decompile time: 0.48 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
return game:DefineFastFlag("MomentsCommentLevelEvents", false)
    and require(Parent.SharedFlags).FFlagMomentsComments