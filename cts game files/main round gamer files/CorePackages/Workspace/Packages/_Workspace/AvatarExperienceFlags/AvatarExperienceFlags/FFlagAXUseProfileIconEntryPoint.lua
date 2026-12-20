-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXUseProfileIconEntryPoint
-- Decompile time: 1.08 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceFlags")).Parent
local SharedFlags = require(Parent.SharedFlags)
local FFlagAXEnableProfileTab = SharedFlags.FFlagAXEnableProfileTab
local FFlagAXPPEReturnToEntrySurface = SharedFlags.FFlagAXPPEReturnToEntrySurface

return game:DefineFastFlag("AXUseProfileIconEntryPoint", false)
    and FFlagAXEnableProfileTab and FFlagAXPPEReturnToEntrySurface