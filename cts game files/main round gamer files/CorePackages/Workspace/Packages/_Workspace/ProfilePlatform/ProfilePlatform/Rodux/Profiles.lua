-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Rodux.Profiles
-- Decompile time: 0.73 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
return (require(ProfilePlatform.Parent.Rodux)).combineReducers({
    Community = require(ProfilePlatform.Rodux.ProfileTypes.Community),
    User = require(ProfilePlatform.Rodux.ProfileTypes.User),
    Contact = require(ProfilePlatform.Rodux.ProfileTypes.Contact),
})