-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Flags.FFlagMomentsFixTappedMomentIndex
-- Decompile time: 0.70 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
return game:DefineFastFlag("MomentsFixTappedMomentIndex", false)
    and require(Parent.SharedFlags).FFlagMomentsOptimisticProfilePending
        and require(script.Parent.FFlagMomentsModeratedMomentPage)