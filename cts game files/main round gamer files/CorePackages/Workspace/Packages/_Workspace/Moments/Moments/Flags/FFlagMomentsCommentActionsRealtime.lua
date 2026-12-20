-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Flags.FFlagMomentsCommentActionsRealtime
-- Decompile time: 0.45 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
return game:DefineFastFlag("MomentsCommentActionsRealtime", false)
    and require(Parent.SharedFlags).FFlagMomentsComments