-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Utils.userIdExists
-- Decompile time: 0.55 ms

return function(a1) -- Line: 1; types: a1: string
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1 ~= "" then
            v1 = 0 < (tonumber(a1))
        end
    end

    return v1
end