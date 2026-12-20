-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Dictionary.getDeepValue
-- Decompile time: 0.44 ms

return function(a1, a2) -- Line: 19
    local v1 = a1

    for i, v in ipairs(a2:split(".")) do
        if not v1[v] then
            return nil
        end

        v1 = v1[v]
    end

    return v1
end