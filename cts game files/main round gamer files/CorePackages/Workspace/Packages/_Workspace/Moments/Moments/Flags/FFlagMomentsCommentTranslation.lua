-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Flags.FFlagMomentsCommentTranslation
-- Decompile time: 0.47 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
return game:DefineFastFlag("MomentsCommentTranslation", false)
    and require(Parent.SharedFlags).FFlagMomentsComments