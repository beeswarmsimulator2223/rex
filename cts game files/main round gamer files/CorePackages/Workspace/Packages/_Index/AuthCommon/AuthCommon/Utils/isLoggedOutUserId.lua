-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.isLoggedOutUserId
-- Decompile time: 0.57 ms

return function(a1) -- Line: 3; types: a1: string?
    local v1 = true

    if a1 ~= nil then
        v1 = true

        if a1 ~= "" then
            v1 = true

            if a1 ~= "-1" then
                v1 = a1 == "0"
            end
        end
    end

    return v1
end