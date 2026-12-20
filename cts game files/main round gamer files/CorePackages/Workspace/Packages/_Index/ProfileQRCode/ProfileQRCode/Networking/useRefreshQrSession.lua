-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Networking.useRefreshQrSession
-- Decompile time: 0.58 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local refreshQrSession = require(ProfileQRCode.Networking.refreshQrSession)

return function() -- Line: 8; upvalues: useDispatch (val), refreshQrSession (val)
    local u1 = useDispatch()
    return function() -- Line: 11; upvalues: u1 (val), refreshQrSession (upval)
        return u1(refreshQrSession.API()):catch(function() -- Line: 12
        end)
    end
end