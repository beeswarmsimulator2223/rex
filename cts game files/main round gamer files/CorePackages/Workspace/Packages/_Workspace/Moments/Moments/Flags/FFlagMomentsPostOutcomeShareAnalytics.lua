-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Flags.FFlagMomentsPostOutcomeShareAnalytics
-- Decompile time: 0.51 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
return game:DefineFastFlag("MomentsPostOutcomeShareAnalytics", false)
    and require(Parent.SharedFlags).FFlagMomentsPostFeedbackShare