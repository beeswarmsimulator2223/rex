-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileInsights.ProfileInsights.Formatters.getFriendRequestOriginText
-- Decompile time: 0.47 ms

local ProfileInsights = script:FindFirstAncestor("ProfileInsights")
local FriendRequestOriginSource = require(ProfileInsights.Enums).FriendRequestOriginSource

return function(a1, a2) -- Line: 12; upvalues: FriendRequestOriginSource (val); types: a1: number?, a2: table
    if a1 == FriendRequestOriginSource.QrCode then
        return a2.fromQrCode
    end

    if a1 == FriendRequestOriginSource.PhoneContactImporter then
        return a2.fromContacts
    end

    if a1 == FriendRequestOriginSource.PlayerSearch then
        return a2.fromSearch
    end

    return nil
end