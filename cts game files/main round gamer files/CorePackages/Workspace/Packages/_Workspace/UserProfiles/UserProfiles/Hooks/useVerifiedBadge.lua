-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Hooks.useVerifiedBadge
-- Decompile time: 1.39 ms

local UserProfiles = script:FindFirstAncestor("UserProfiles")
local Parent = UserProfiles.Parent
local SignalsReact = require(Parent.SignalsReact)
local u14 = require(UserProfiles.Stores.VerifiedBadgeDisplayStore).get()

return function(a1) -- Line: 13; upvalues: u14 (val), SignalsReact (val); types: a1: userdata
    return (SignalsReact.useSignalState((u14.getBadgeVisibilitySignal(a1.UserId))))
end