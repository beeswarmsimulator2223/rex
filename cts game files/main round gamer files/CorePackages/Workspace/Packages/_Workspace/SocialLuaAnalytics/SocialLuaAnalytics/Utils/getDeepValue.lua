-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Utils.getDeepValue
-- Decompile time: 0.68 ms

return function(a1, a2) -- Line: 1; types: a2: string
    local v1 = a1

    for i, v in ipairs(a2:split(".")) do
        if not v1[v] then
            return nil
        end

        v1 = v1[v]
    end

    return v1
end