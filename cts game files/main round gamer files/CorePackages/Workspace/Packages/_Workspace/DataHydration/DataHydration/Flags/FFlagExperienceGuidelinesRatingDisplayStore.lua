-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Flags.FFlagExperienceGuidelinesRatingDisplayStore
-- Decompile time: 0.85 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local FFlagDataHydrationAccountReset = (require(Parent.SharedFlags)).FFlagDataHydrationAccountReset

return game:DefineFastFlag("ExperienceGuidelinesRatingDisplayStore", false) and FFlagDataHydrationAccountReset