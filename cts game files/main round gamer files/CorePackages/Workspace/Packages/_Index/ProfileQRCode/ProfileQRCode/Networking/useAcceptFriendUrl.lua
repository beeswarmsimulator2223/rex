-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Networking.useAcceptFriendUrl
-- Decompile time: 0.54 ms

local Parent = (script:FindFirstAncestor("ProfileQRCode")).Parent
local u12 = require(Parent.DataHydration).Friends.FriendsStore.get()

return function() -- Line: 6; upvalues: u12 (val)
    return function(a1, a2) -- Line: 7; upvalues: u12 (upval); types: a1: string, a2: string
        return u12.AcceptFriendRequest(a2)
    end
end