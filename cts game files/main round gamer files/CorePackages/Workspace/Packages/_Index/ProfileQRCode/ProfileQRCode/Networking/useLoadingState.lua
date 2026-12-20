-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Networking.useLoadingState
-- Decompile time: 1.05 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local createOrGetProfileShareUrl = require(ProfileQRCode.Networking.createOrGetProfileShareUrl)

return function() -- Line: 7; upvalues: useSelector (val), createOrGetProfileShareUrl (val)
    return useSelector(function(a1) -- Line: 8; upvalues: createOrGetProfileShareUrl (upval)
        return createOrGetProfileShareUrl.getStatus(a1)
    end)
end