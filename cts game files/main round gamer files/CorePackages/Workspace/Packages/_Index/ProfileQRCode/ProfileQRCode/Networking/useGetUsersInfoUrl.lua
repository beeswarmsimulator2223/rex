-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Networking.useGetUsersInfoUrl
-- Decompile time: 0.60 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local configureRoduxUsers = require(ProfileQRCode.Networking.configureRoduxUsers)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch

return function() -- Line: 7; upvalues: useDispatch (val), configureRoduxUsers (val)
    local u1 = useDispatch()
    return function(a1) -- Line: 10; upvalues: u1 (val), configureRoduxUsers (upval); types: a1: string
        return u1(configureRoduxUsers.GetUserV2FromUserId.API(a1))
    end
end