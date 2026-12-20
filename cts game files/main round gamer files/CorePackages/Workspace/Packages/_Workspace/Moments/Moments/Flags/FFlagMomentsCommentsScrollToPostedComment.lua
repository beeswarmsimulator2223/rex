-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Flags.FFlagMomentsCommentsScrollToPostedComment
-- Decompile time: 0.52 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
return game:DefineFastFlag("MomentsCommentsScrollToPostedComment", false)
    and require(Parent.SharedFlags).FFlagMomentsComments