-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryUtils.DiscoveryUtils.validateProps
-- Decompile time: 0.61 ms

return function(a1, a2) -- Line: 1; types: a1: function
    if _G.__DEV__ or _G.__DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__ then
        local v1, v2 = a1(a2)

        if not v1 then
            error((("prop validation failed: %*"):format(v2)))
        end
    end
end