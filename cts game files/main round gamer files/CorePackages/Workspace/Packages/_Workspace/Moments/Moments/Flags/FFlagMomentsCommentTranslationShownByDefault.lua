-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Flags.FFlagMomentsCommentTranslationShownByDefault
-- Decompile time: 0.44 ms

local Moments = script:FindFirstAncestor("Moments")
return game:DefineFastFlag("MomentsCommentTranslationShownByDefault", false)
    and require(Moments.Flags.FFlagMomentsCommentTranslation)