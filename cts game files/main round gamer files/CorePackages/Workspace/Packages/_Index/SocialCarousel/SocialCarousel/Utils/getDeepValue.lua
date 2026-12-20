-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Utils.getDeepValue
-- Decompile time: 0.42 ms

return function(a1, a2) -- Line: 1; types: a2: string
    local v1 = a1

    for i, v in ipairs(a2:split(".")) do
        if v1[v] == nil then
            return nil
        end

        v1 = v1[v]
    end

    return v1
end