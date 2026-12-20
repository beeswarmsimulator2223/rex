-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Flags.FFlagAboutBeforeActionClient
-- Decompile time: 1.21 ms

local Parent = (script:FindFirstAncestor("ProfilePlatform")).Parent
local FFlagProfilePlatformNewProfileHeader = (require(Parent.SharedFlags)).FFlagProfilePlatformNewProfileHeader

return game:DefineFastFlag("ProfilePlatformAboutBeforeActionClient", false)
    and FFlagProfilePlatformNewProfileHeader