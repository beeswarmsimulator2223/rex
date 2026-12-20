-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Networking.useGetProfileShareUrl
-- Decompile time: 0.56 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local createOrGetProfileShareUrl = require(ProfileQRCode.Networking.createOrGetProfileShareUrl)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch

return function() -- Line: 7; upvalues: useDispatch (val), createOrGetProfileShareUrl (val)
    local u1 = useDispatch()
    return function() -- Line: 10; upvalues: u1 (val), createOrGetProfileShareUrl (upval)
        return u1(createOrGetProfileShareUrl.API()):catch(function() -- Line: 11
        end)
    end
end