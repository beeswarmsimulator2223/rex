-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Networking.checkQrSession
-- Decompile time: 0.62 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local myRoduxNetworking = require(ProfilePlatform.Networking.myRoduxNetworking)
local Parent = ProfilePlatform.Parent
local Http = require(Parent.Http)

return myRoduxNetworking.GET(
    "CheckQRSession",
    function(a1, a2) -- Line: 6; upvalues: Http (val)
        return (((a1(Http.Url.FRIEND_URL):path("my")):path("friends")):path((tostring(a2)))):path("check-qr-session")
    end
)