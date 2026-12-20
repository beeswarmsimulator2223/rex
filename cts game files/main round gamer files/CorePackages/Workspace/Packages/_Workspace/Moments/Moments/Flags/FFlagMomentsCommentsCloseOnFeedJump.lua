-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Flags.FFlagMomentsCommentsCloseOnFeedJump
-- Decompile time: 0.58 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
return game:DefineFastFlag("MomentsCommentsCloseOnFeedJump", false)
    and require(Parent.SharedFlags).FFlagMomentsComments