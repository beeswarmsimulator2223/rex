-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Utils.isPresenceInGame
-- Decompile time: 1.98 ms

return function(a1) -- Line: 8; types: a1: table?
    if not a1 then
        return false
    end

    local v1 = false

    if a1.userPresenceType == "InGame" then
        v1 = false

        if a1.universeId ~= nil then
            v1 = a1.universeId ~= ""
        end
    end

    return v1
end