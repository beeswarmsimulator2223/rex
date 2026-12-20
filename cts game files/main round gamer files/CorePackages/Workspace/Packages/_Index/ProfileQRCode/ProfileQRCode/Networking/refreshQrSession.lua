-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Networking.refreshQrSession
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("ProfileQRCode")).Parent
local Http = require(Parent.Http)

local function u14(a1, a2) -- Line: 9; upvalues: Http (val); types: a1: function
    return (((a1(Http.Url.FRIEND_URL):path("my")):path("friends")):path("refresh-qr-session")):body({})
end

return (function(a1) -- Line: 13; upvalues: u14 (val)
    return a1.POST(script.Name, u14)
end)((require(script.Parent.configuredRoduxNetworking)))