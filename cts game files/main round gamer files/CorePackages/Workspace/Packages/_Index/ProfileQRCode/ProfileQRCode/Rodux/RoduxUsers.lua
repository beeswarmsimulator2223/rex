-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Rodux.RoduxUsers
-- Decompile time: 0.47 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
return (require(ProfileQRCode.Parent.LuaSocialLibrariesDeps)).RoduxUsers.config({keyPath = (require(ProfileQRCode.Common.Constants)).RODUX_KEY .. ".Users"})