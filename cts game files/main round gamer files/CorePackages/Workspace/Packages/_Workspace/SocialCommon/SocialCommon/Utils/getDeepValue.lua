-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Utils.getDeepValue
-- Decompile time: 0.67 ms

return function(a1, a2) -- Line: 17; types: a2: string
    local v1 = a1

    if not v1 then
        return nil
    end

    for i, v in ipairs(a2:split(".")) do
        if v1[v] == nil then
            return nil
        end

        v1 = v1[v]
    end

    return v1
end