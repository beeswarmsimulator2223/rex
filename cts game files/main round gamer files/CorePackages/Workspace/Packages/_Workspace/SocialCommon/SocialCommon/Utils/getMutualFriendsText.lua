-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Utils.getMutualFriendsText
-- Decompile time: 0.67 ms

return function(a1) -- Line: 14; types: a1: table
    if a1.mutualFriendsCount == 0 then
        return ""
    end

    if a1.mutualFriendsCount == 1 then
        return a1.localized.singularMutualConnection
    end

    return a1.localized.mutualConnections
end