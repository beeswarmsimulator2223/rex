-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfileTemplateSection.profileTemplateSections
-- Decompile time: 0.95 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Enums = require(ProfilePlatform.Common.Enums)

require(script.Parent.Types)

local v1 = {}
v1[Enums.Components.FavoriteExperiences] = (require(script.Parent.Sections.Favorites))
v1[Enums.Components.PlayerBadges] = (require(script.Parent.Sections.Badges))

return v1